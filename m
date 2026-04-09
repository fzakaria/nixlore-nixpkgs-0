From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages: remove gradle-wrapper.properties
Date: Thu, 09 Apr 2026 18:48:33 +0000
Message-ID: <508396.patch.175fffa31c01@nixpkgs.nixlore.dev>
In-Reply-To: <508396@nixpkgs.nixlore.dev>
References: <508396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508396/commits/175fffa31c010b0e840297afb6aec2c845b0ca09
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index eaa6ef2f5bf3..649620131715 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -248,6 +248,13 @@ stdenv.mkDerivation (finalAttrs: {
       if [ "${artifact.path}" != "$temp_path" ]; then
         rm --recursive --force "$temp_path"
       fi
+      ${
+        # Gradle Wrapper requires some files to be removed
+        # https://github.com/flutter/flutter/blob/81c87ea165df95681eb3a07e1f442983bf0e0e17/packages/flutter_tools/lib/src/flutter_cache.dart#L562-L563
+        lib.optionalString (
+          artifact.target == "bin/cache/artifacts/gradle_wrapper"
+        ) ''rm "$target_path/NOTICE" "$target_path/gradle/wrapper/gradle-wrapper.properties"''
+      }
     '') artifacts}
 
     cp --recursive . $out
