From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] lxde.lxpanel: 0.10.1 -> 0.11.1
Date: Sat, 23 Aug 2025 07:38:28 +0000
Message-ID: <436105.patch.abe24880dcb8@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105/commits/abe24880dcb8c8f22fd204d7cd477e0eee12f9dc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxpanel/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
index f2ae37e93620..c970ea9e4ac3 100644
--- a/pkgs/desktops/lxde/core/lxpanel/default.nix
+++ b/pkgs/desktops/lxde/core/lxpanel/default.nix
@@ -32,24 +32,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxpanel";
-  version = "0.10.1";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "lxde";
     repo = "lxpanel";
     tag = finalAttrs.version;
-    hash = "sha256-YUoDFO+Ip6uWjXMP+PTJqcfiGPAE4EfjQz8F4M0FxZM=";
+    hash = "sha256-jpe5AfRkyTVKQ9biOJiWKv0OVqP8gRCzfhSLDjnrEPc=";
   };
 
-  patches = [
-    # fix build with gcc14
-    # https://github.com/lxde/lxpanel/commit/0853b0fc981285ebd2ac52f8dfc2a09b1090748c
-    (fetchpatch2 {
-      url = "https://github.com/lxde/lxpanel/commit/0853b0fc981285ebd2ac52f8dfc2a09b1090748c.patch?full_index=1";
-      hash = "sha256-lj4CWdiUQhEc9J8UNKcP7/tmsGnPjA5pwXAok5YFW4M=";
-    })
-  ];
-
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
@@ -88,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.ryneeverett ];
     platforms = lib.platforms.linux;
+    mainProgram = "lxpanel";
   };
 })
