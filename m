From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ubports-click: use passthru
Date: Mon, 09 Mar 2026 20:38:09 +0000
Message-ID: <498346.patch.ced70ecb3026@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/ced70ecb30265706e4a2a3ea4a2a9690b004a70a
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-click/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index 8f46c2a2581a..e786975426f6 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -148,6 +148,9 @@ let
 
     passthru = {
       updateScript = gitUpdater { };
+      tests.pkg-config = testers.hasPkgConfigModules {
+        package = self;
+      };
     };
 
     meta = {
@@ -168,10 +171,3 @@ let
   };
 in
 self
-// {
-  passthru = self.passthru // {
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = self;
-    };
-  };
-}
