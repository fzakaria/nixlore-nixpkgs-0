From: "Youssef Fathy" <32334265+0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 12:48:04 +0000
Message-ID: <438249.patch.9b4eabbd7adc@nixpkgs.nixlore.dev>
In-Reply-To: <438249@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249/commits/9b4eabbd7adce497e4a229440eaee94e37a620fc
X-GitHub-Login: 0xzer0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-pray/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/go/go-pray/package.nix

diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
new file mode 100644
index 000000000000..0f42440c0dba
--- /dev/null
+++ b/pkgs/by-name/go/go-pray/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  alsa-lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-pray";
+  version = "0.1.13";
+
+  src = fetchFromGitHub {
+    owner = "0xzer0x";
+    repo = "go-pray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qMADzeZgZR9iu6A8UffTG+5MbPGm7vKMvhmH5fME7qg=";
+    # NOTE: Required for setting build time
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorHash = "sha256-qMTg2Vsk0nte1O8sbNWN5CCCpgpWLvcb2RuGMoEngYE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    alsa-lib
+    installShellFiles
+  ];
+  ldflags = [
+    "-X github.com/0xzer0x/go-pray/internal/version.version=${finalAttrs.version}"
+  ];
+
+  preBuild = ''
+    ldflags+=" -X github.com/0xzer0x/go-pray/internal/version.buildTime=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  buildInputs = [ alsa-lib ];
+
+  postInstall = ''
+    # NOTE: Create temporary config file to supress missing config error
+    printf 'calculation: { method: "UAQ" }\nlocation: { lat: 0, long: 0 }\n' > tmpconfig.yml
+    installShellCompletion --cmd go-pray \
+      --bash <($out/bin/go-pray --config=tmpconfig.yml completion bash) \
+      --fish <($out/bin/go-pray --config=tmpconfig.yml completion fish) \
+      --zsh <($out/bin/go-pray --config=tmpconfig.yml completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Prayer times CLI to remind you to Go pray";
+    homepage = "https://github.com/0xzer0x/go-pray";
+    changelog = "https://github.com/0xzer0x/go-pray/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ _0xzer0x ];
+    platforms = platforms.linux;
+    mainProgram = "go-pray";
+  };
+})
