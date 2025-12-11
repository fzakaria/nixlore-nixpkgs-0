From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] akkoma-admin-fe: remove all-packages.nix definition
Date: Thu, 11 Dec 2025 01:21:15 +0000
Message-ID: <469771.patch.7c3cdbd07aee@nixpkgs.nixlore.dev>
In-Reply-To: <469771@nixpkgs.nixlore.dev>
References: <469771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469771/commits/7c3cdbd07aee72cfa307c4ca6d83c303d1b0422e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma-admin-fe/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
index e60d6588b254..c5f04681b40d 100644
--- a/pkgs/by-name/ak/akkoma-admin-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitea,
   yarn-berry_3,
   nodejs,
-  python3,
+  python311,
   pkg-config,
   libsass,
   xcbuild,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     yarn-berry
     nodejs
     pkg-config
-    python3
+    python311
     libsass
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1e012f2a55d..9d9f55192857 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -974,10 +974,6 @@ with pkgs;
 
   opnplug = adlplug.override { type = "OPN"; };
 
-  akkoma-admin-fe = callPackage ../by-name/ak/akkoma-admin-fe/package.nix {
-    python3 = python311;
-  };
-
   aegisub = callPackage ../by-name/ae/aegisub/package.nix (
     {
       luajit = luajit.override { enable52Compat = true; };
