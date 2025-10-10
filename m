From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superfile: 1.3.3 -> 1.6.0#450661
Date: Fri, 10 Oct 2025 12:17:12 +0000
Message-ID: <450661.patch.15232e7ad0f7@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661/commits/15232e7ad0f79e85450558b7414dd61e5280af39
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 50 ++++++++++++++++-----------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 2e99634fed01..2c2a1665495d 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -6,53 +6,61 @@
   nix-update-script,
   writableTmpDirAsHomeHook,
   exiftool,
+  zoxide,
 }:
-let
-  version = "1.3.3";
-  tag = "v${version}";
-in
-buildGoModule {
+
+buildGoModule (finalAttrs: {
   pname = "superfile";
-  inherit version;
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "yorukot";
     repo = "superfile";
-    inherit tag;
-    hash = "sha256-A1SWsBcPtGNbSReslp5L3Gg4hy3lDSccqGxFpLfVPrk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JETdQ42vGPnpviCAR29BSdBTG+huWRr5syN5NysnAlo=";
   };
 
-  vendorHash = "sha256-sqt0BzJW1nu6gYAhscrXlTAbwIoUY7JAOuzsenHpKEI=";
+  vendorHash = "sha256-d2Yo8fWJ2fj7RJrnktljY6TkEPq6Tnbdh2BM4DIAr0E=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  nativeBuildInputs = [ exiftool ];
+  # TestLayout test does not support parallel testing
+  enableParallelBuilding = false;
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  __structuredAttrs = true;
 
-  # Upstream notes that this could be flaky, and it consistently fails for me.
-  checkFlags = [
-    "-skip=^TestReturnDirElement/Sort_by_Date$"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Only failing on nix darwin. I suspect this is due to the way
-    # darwin handles file permissions.
-    "-skip=^TestCompressSelectedFiles"
+  nativeBuildInputs = [
+    exiftool
+    zoxide
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  preCheck = ''
+    mkdir -p $HOME/.local/share/superfile
+
+    # TestLayout expects at least one entry
+    touch "$HOME/test-file"
+
+    # TestFileDelete/Move_to_trash needs .Trash available
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$HOME/.Trash"
+    ''}
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Pretty fancy and modern terminal file manager";
     homepage = "https://github.com/yorukot/superfile";
-    changelog = "https://github.com/yorukot/superfile/blob/${tag}/changelog.md";
+    changelog = "https://github.com/yorukot/superfile/blob/${finalAttrs.src.tag}/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       redyf
     ];
     mainProgram = "superfile";
   };
-}
+})
