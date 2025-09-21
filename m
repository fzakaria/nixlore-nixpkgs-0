From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laszip: 3.4.3 -> 3.4.4
Date: Sun, 21 Sep 2025 21:37:51 +0000
Message-ID: <445076.patch.01f6588a2484@nixpkgs.nixlore.dev>
In-Reply-To: <445076@nixpkgs.nixlore.dev>
References: <445076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445076/commits/01f6588a2484a9a448ef5fbba34ee94157cefcf1
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/laszip/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/laszip/package.nix b/pkgs/by-name/la/laszip/package.nix
index 0f82562f2ffd..4b4250ec37db 100644
--- a/pkgs/by-name/la/laszip/package.nix
+++ b/pkgs/by-name/la/laszip/package.nix
@@ -7,16 +7,18 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.4.3";
+  version = "3.4.4";
   pname = "laszip";
 
   src = fetchFromGitHub {
     owner = "LASzip";
     repo = "LASzip";
     rev = finalAttrs.version;
-    hash = "sha256-9fzal54YaocONtguOCxnP7h1LejQPQ0dKFiCzfvTjCY=";
+    hash = "sha256-v/oLU69zqDW1o1HTlay7GDh1Kbmv1rarII2Fz5HWCqg=";
   };
 
+  hardeningDisable = [ "format" ]; # -Werror=format-security
+
   nativeBuildInputs = [
     cmake
   ]
