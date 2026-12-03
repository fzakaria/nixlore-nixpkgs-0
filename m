From: "Mathys-Gasnier" <mathys35.gasnier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pug-lsp: init at 0.1.0
Date: Thu, 03 Dec 2026 11:07:13 +0000
Message-ID: <597031.patch.fb25e35cb49a@nixpkgs.nixlore.dev>
In-Reply-To: <597031@nixpkgs.nixlore.dev>
References: <597031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597031/commits/fb25e35cb49afce644ec0371ea059298f54347b4
X-GitHub-Login: Mathys-Gasnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 +++++
 pkgs/by-name/pu/pug-lsp/package.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pu/pug-lsp/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cb599954b6be..ed401701d1c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18718,6 +18718,11 @@
     githubId = 35696151;
     name = "mathstlouis";
   };
+  mathys-gasnier = {
+    name = "Mathys Gasnier";
+    github = "Mathys-Gasnier";
+    githubId = 129096726;
+  };
   matklad = {
     email = "aleksey.kladov@gmail.com";
     github = "matklad";
diff --git a/pkgs/by-name/pu/pug-lsp/package.nix b/pkgs/by-name/pu/pug-lsp/package.nix
new file mode 100644
index 000000000000..5e76b9d23e51
--- /dev/null
+++ b/pkgs/by-name/pu/pug-lsp/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "pug-lsp";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "opa-oz";
+    repo = "pug-lsp";
+    rev = "v${version}";
+    hash = "sha256-H9kw81Y3ZiwV2CcFUwjLHigr6F0pFxKUPIPiM7JQLk4=";
+  };
+
+  vendorHash = "sha256-WQS8yx2g1j30SpBTCIIpbpHiPW4n2XqT4tnJtY9FQxA=";
+
+  meta = {
+    homepage = "https://github.com/opa-oz/pug-lsp";
+    description = "An implementation of the Language Protocol Server for Pug.js";
+    license = lib.licenses.mit;
+    mainProgram = "pug-lsp";
+    maintainers = with lib.maintainers; [ mathys-gasnier ];
+  };
+}
