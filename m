From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] moor: modernize
Date: Thu, 21 Aug 2025 21:27:39 +0000
Message-ID: <435670.patch.fedfddc5c4d4@nixpkgs.nixlore.dev>
In-Reply-To: <435670@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670/commits/fedfddc5c4d4d801035f11c35150a20e7b168b83
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moor/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 9de11015a140..e44e9e25334f 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -3,16 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "moor";
   version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "moor";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5MiTxspdNTFfLnif5C3gcQ0suxRrjerlZl2+kPAjiBM=";
   };
 
@@ -20,22 +21,27 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
-    installManPage ./moor.1
-  '';
-
   ldflags = [
     "-s"
     "-w"
     "-X"
-    "main.versionString=v${version}"
+    "main.versionString=v${finalAttrs.version}"
   ];
 
-  meta = with lib; {
+  postInstall = ''
+    installManPage ./moor.1
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Nice-to-use pager for humans";
     homepage = "https://github.com/walles/moor";
-    license = licenses.bsd2WithViews;
+    changelog = "https://github.com/walles/moor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2WithViews;
     mainProgram = "moor";
-    maintainers = with maintainers; [ foo-dogsquared ];
+    maintainers = with lib.maintainers; [ foo-dogsquared ];
   };
-}
+})
