From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: do not force structuredAttrs = false
Date: Mon, 10 Aug 2026 14:37:20 +0000
Message-ID: <551163.patch.bf5d57e3c89b@nixpkgs.nixlore.dev>
In-Reply-To: <551163@nixpkgs.nixlore.dev>
References: <551163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551163/commits/bf5d57e3c89be36004486220a2ba6a0267b1108d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks structuredAttrsByDefault unnecessarily.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 965cc45b58dc..6c48b6dde51f 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -838,7 +838,6 @@ stdenv.mkDerivation (
       in
       "remove-references-to ${lib.concatMapStringsSep " " (o: "-t ${o}") toStrip} config.h";
 
-    __structuredAttrs = versionAtLeast version "9";
     strictDeps = true;
 
     nativeBuildInputs = [
@@ -1110,4 +1109,7 @@ stdenv.mkDerivation (
       "zerocallusedregs"
     ];
   }
+  // lib.optionalAttrs (versionAtLeast version "9") {
+    __structuredAttrs = true;
+  }
 )
