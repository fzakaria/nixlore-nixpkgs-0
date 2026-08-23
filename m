From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgit2: add linking exception
Date: Sun, 23 Aug 2026 09:24:25 +0000
Message-ID: <555691.patch.130ca7de82ac@nixpkgs.nixlore.dev>
In-Reply-To: <555691@nixpkgs.nixlore.dev>
References: <555691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555691/commits/130ca7de82ac1d03e22808ffe21bbe39092615fa
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgit2's license includes a very permissive GPLv2 exception that covers
both static and dynamic linking.
---
 lib/licenses/licenses.nix           | 5 +++++
 pkgs/by-name/li/libgit2/package.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8291e068ded0..6ddb588312fa 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -715,6 +715,11 @@ lib.mapAttrs mkLicense (
       url = "https://geant4.web.cern.ch/geant4/license/LICENSE.html";
     };
 
+    gccException20 = {
+      spdxId = "GCC-exception-2.0";
+      fullName = "GCC Runtime Library exception 2.0";
+    };
+
     gccException31 = {
       spdxId = "GCC-exception-3.1";
       fullName = "GCC Runtime Library exception 3.1";
diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index f6fec301ef4a..b2a82717f6cf 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Linkable library implementation of Git that you can use in your application";
     mainProgram = "git2";
     homepage = "https://libgit2.org/";
-    license = lib.licenses.gpl2Only;
+    license = with lib.licenses; WITH gpl2Only gccException20;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
