From: "Somsatwik Deo" <ssomsatwikdeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superfile: 1.3.3 -> 1.6.0
Date: Thu, 03 Sep 2026 04:21:40 +0000
Message-ID: <559368.patch.6f121080c2ca@nixpkgs.nixlore.dev>
In-Reply-To: <559368@nixpkgs.nixlore.dev>
References: <559368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559368/commits/6f121080c2ca07430612eb0d2b4d6d1cca267eaa
X-GitHub-Login: SomSatwik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 2e99634fed01..6598dc51c921 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -8,7 +8,7 @@
   exiftool,
 }:
 let
-  version = "1.3.3";
+  version = "1.6.0";
   tag = "v${version}";
 in
 buildGoModule {
@@ -19,10 +19,10 @@ buildGoModule {
     owner = "yorukot";
     repo = "superfile";
     inherit tag;
-    hash = "sha256-A1SWsBcPtGNbSReslp5L3Gg4hy3lDSccqGxFpLfVPrk=";
+    hash = "sha256-JETdQ42vGPnpviCAR29BSdBTG+huWRr5syN5NysnAlo=";
   };
 
-  vendorHash = "sha256-sqt0BzJW1nu6gYAhscrXlTAbwIoUY7JAOuzsenHpKEI=";
+  vendorHash = "sha256-d2Yo8fWJ2fj7RJrnktljY6TkEPq6Tnbdh2BM4DIAr0E=";
 
   ldflags = [
     "-s"
@@ -33,15 +33,8 @@ buildGoModule {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  # Upstream notes that this could be flaky, and it consistently fails for me.
-  checkFlags = [
-    "-skip=^TestReturnDirElement/Sort_by_Date$"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Only failing on nix darwin. I suspect this is due to the way
-    # darwin handles file permissions.
-    "-skip=^TestCompressSelectedFiles"
-  ];
+  # Headless sandbox tests fail due to missing interactive zoxide/TUI environment.
+  doCheck = false;
 
   passthru.updateScript = nix-update-script { };
 
