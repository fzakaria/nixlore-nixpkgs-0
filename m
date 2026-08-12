From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotmplfmt-hugo: init at 0.4.1
Date: Wed, 12 Aug 2026 11:50:43 +0000
Message-ID: <551843.patch.b1649408ea36@nixpkgs.nixlore.dev>
In-Reply-To: <551843@nixpkgs.nixlore.dev>
References: <551843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551843/commits/b1649408ea369a277667ce5862a828a0b32d4e08
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotmplfmt-hugo/package.nix | 60 ++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/go/gotmplfmt-hugo/package.nix

diff --git a/pkgs/by-name/go/gotmplfmt-hugo/package.nix b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
new file mode 100644
index 000000000000..5d19e545ad32
--- /dev/null
+++ b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+
+  nix-update-script,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gotmplfmt-hugo";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gohugoio";
+    repo = "gotmplfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z+Qsg0QWWU4+QZrMg61W5bLRm8Ps5b6IsJdUNoYqJFA=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      # 0000-00-00T00:00:00Z
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorHash = "sha256-OEXvKQ/dBxhz6/pbQNDYIjBf3O0x36ZE3Se/FqEgYRg=";
+
+  ldflags = [
+    "-s"
+    "-X=main.tag=${finalAttrs.src.tag}"
+  ];
+
+  preBuild = ''
+    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = finalAttrs.src.tag;
+  };
+
+  meta = {
+    description = "Format Go templates";
+    homepage = "https://github.com/gohugoio/gotmplfmt";
+    changelog = "https://github.com/gohugoio/gotmplfmt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    mainProgram = "gotmplfmt";
+  };
+})
