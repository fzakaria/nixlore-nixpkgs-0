From: "Youssef Fathy" <32334265+0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-pray: init at 0.1.14
Date: Wed, 29 Oct 2025 05:19:18 +0000
Message-ID: <456669.patch.4802269fc04f@nixpkgs.nixlore.dev>
In-Reply-To: <456669@nixpkgs.nixlore.dev>
References: <456669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456669/commits/4802269fc04f8c4c7ca526979f0bc1bfe16557f2
X-GitHub-Login: 0xzer0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-pray/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/go/go-pray/package.nix

diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
new file mode 100644
index 000000000000..3905b90ef88b
--- /dev/null
+++ b/pkgs/by-name/go/go-pray/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  alsa-lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-pray";
+  version = "0.1.14";
+
+  src = fetchFromGitHub {
+    owner = "0xzer0x";
+    repo = "go-pray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8DMGw/lHawORwELIedcml2Kew/q5EGL1Jbf70amHuJU=";
+  };
+
+  vendorHash = "sha256-qMTg2Vsk0nte1O8sbNWN5CCCpgpWLvcb2RuGMoEngYE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [ alsa-lib ];
+
+  ldflags = [
+    "-X github.com/0xzer0x/go-pray/internal/version.version=${finalAttrs.version}"
+    "-X github.com/0xzer0x/go-pray/internal/version.buildTime=1980-01-01T00:00:00Z"
+  ];
+
+  # NOTE: Create temporary config file to supress missing config error
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    printf 'calculation: { method: "UAQ" }\nlocation: { lat: 0, long: 0 }\n' > tmpconfig.yml
+    installShellCompletion --cmd go-pray \
+      --bash <($out/bin/go-pray --config=tmpconfig.yml completion bash) \
+      --fish <($out/bin/go-pray --config=tmpconfig.yml completion fish) \
+      --zsh <($out/bin/go-pray --config=tmpconfig.yml completion zsh)
+    rm tmpconfig.yml
+  '';
+
+  meta = {
+    description = "Prayer times CLI to remind you to Go pray";
+    homepage = "https://github.com/0xzer0x/go-pray";
+    changelog = "https://github.com/0xzer0x/go-pray/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ _0xzer0x ];
+    platforms = lib.platforms.linux;
+    mainProgram = "go-pray";
+  };
+})
