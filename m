From: "yunz-dev" <112053367+yunz-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bunster: 0.9.0 -> 0.14.0
Date: Mon, 22 Sep 2025 17:30:39 +0000
Message-ID: <445285.patch.bd1ab0da757b@nixpkgs.nixlore.dev>
In-Reply-To: <445285@nixpkgs.nixlore.dev>
References: <445285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445285/commits/bd1ab0da757b0c32c1af9d665f07a3d946a4228a
X-GitHub-Login: yunz-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-

Update pkgs/by-name/bu/bunster/package.nix

Co-authored-by: diniamo <55629891+diniamo@users.noreply.github.com>

format(bunster)
---
 pkgs/by-name/bu/bunster/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
index a9d285bdf5cb..88d75ed0fe72 100644
--- a/pkgs/by-name/bu/bunster/package.nix
+++ b/pkgs/by-name/bu/bunster/package.nix
@@ -4,34 +4,35 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
-  stdenv,
+  util-linux,
 }:
 
 buildGoModule rec {
   pname = "bunster";
-  version = "0.9.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "yassinebenaid";
     repo = "bunster";
     tag = "v${version}";
-    hash = "sha256-HE5Wp5A0wc5jgs9kNkCH1f82Y+SkILHvOwlQAsC6DVU=";
+    hash = "sha256-7OT4C4A65Q662sO9yGPsYO5Tjph6Defro8+89b8etu0=";
   };
 
-  vendorHash = "sha256-Gs+8J+yEVynsBte3Hnx7jnYRPa/61CIISDbMyDKhPRE=";
-  # checks fail on aarch64-darwin but binary still builds successfully
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  vendorHash = "sha256-Npm4LEINzeAf8qof0Sp86MIxA3uPRjdkMTHn+gtQrfQ=";
+
+  nativeCheckInputs = [ util-linux ];
+  checkFlags = [ "-skip=TestBunster/tests/(conditionals|builtins|01)" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Compile shell scripts to static binaries";
     homepage = "https://github.com/yassinebenaid/bunster";
-    changelog = "https://github.com/yassinebenaid/bunster/releases/tag/v{version}";
+    changelog = "https://github.com/yassinebenaid/bunster/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       yunz
