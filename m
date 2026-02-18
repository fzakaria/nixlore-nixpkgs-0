From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gem-config: tmp
Date: Wed, 18 Feb 2026 08:36:26 +0000
Message-ID: <491672.patch.b5881492b84f@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672/commits/b5881492b84f12e87a8d99edecc6d1b2df9e287a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 2cea54081458..03c5efa6bf8a 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -230,7 +230,7 @@ in
             cp -R unpacked/*/. $out
           '';
         };
-        hash = "sha256-jRBuyAh7eyrfK7b1jjezcUxCbkZDQjWKSjtWpfexBuY=";
+        hash = "sha256-Xw0VWl3qZLvNNmRFHuWkltC1XfoIaHJKWM8Po4FSmoQ=";
       };
 
       dontBuild = false;
@@ -555,12 +555,16 @@ in
             ;
           dontBuild = true;
           installPhase = ''
-            cp -R ext/fast_mmaped_file_rs $out
-            rm $out/Cargo.lock
-            cp Cargo.lock $out
+            gem=$src
+            [ -d "$gem" ] && gem=$(echo "$gem"/*.gem)
+
+            mkdir unpacked
+            tar -xOf "$gem" data.tar.gz | tar -xz -C unpacked
+
+            cp -R unpacked $out
           '';
         };
-        hash = "sha256-7jqaf5RIsc9gq98WBCe3Dd3Fv2X+4echdXU1FSK/xnE=";
+        hash = "sha256-lhD8vlqK9a38ZLBD6YagWnJ/DQ8YqbC1NxEyzYnoLh8=";
       };
 
       nativeBuildInputs = [
