From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: use default nodejs
Date: Mon, 16 Nov 2026 19:15:59 +0000
Message-ID: <589129.patch.fa6cfab645e3@nixpkgs.nixlore.dev>
In-Reply-To: <589129@nixpkgs.nixlore.dev>
References: <589129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589129/commits/fa6cfab645e36d10a41aeb3ebba29da9744f5270
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the nodejs_22 pin. npm >= 11 rejects the upstream v1 lockfile in
`npm ci`, because the git dependency angular-input-dropdown is recorded
without a version. Fetch the same commit as a tarball instead, so the
lockfile can carry its version and integrity.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/ar/ariang/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 65678edbb3a7..51abae022b7e 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  nodejs_22,
   buildNpmPackage,
   copyDesktopItems,
   imagemagick,
@@ -20,9 +19,24 @@ buildNpmPackage rec {
     hash = "sha256-YgT5lUwer5tkP2gHYkTY1LhPJN51nZjSztp7oq0mgXw=";
   };
 
-  nodejs = nodejs_22;
+  # The v1 lockfile stores the git dependency's URL in place of its version,
+  # which npm >= 11 cannot verify against package.json during `npm ci`.
+  # Fetch the same commit as a plain tarball, so the lockfile can record
+  # its version and integrity.
+  postPatch =
+    let
+      gitUrl = "git+https://github.com/mayswind/angular-input-dropdown.git#68670e39816698b3eb98c0e740a0efe77d5fbdd1";
+      tarballUrl = "https://codeload.github.com/mayswind/angular-input-dropdown/tar.gz/68670e39816698b3eb98c0e740a0efe77d5fbdd1";
+    in
+    ''
+      substituteInPlace package.json \
+        --replace-fail '"${gitUrl}"' '"${tarballUrl}"'
+      substituteInPlace package-lock.json \
+        --replace-fail '"version": "${gitUrl}"' '"version": "1.1.2", "resolved": "${tarballUrl}", "integrity": "sha512-RPcedTqQyLf6yrbGVolVyUG3aldu0V3BYx0FLz1fDy0li3sntGiKPKNAKex6IjMdhBGmntkItUr3xg96cGVImg=="' \
+        --replace-fail '"from": "${gitUrl}"' '"from": "${tarballUrl}"'
+    '';
 
-  npmDepsHash = "sha256-7c2hA1E1sXzrlkqZLl2EHj0yLQCeIuyeVns6aVkX0hE=";
+  npmDepsHash = "sha256-pobzDuc7LorgX35rgs9QhkNsMlYqWREt4TOB9ujHG40=";
 
   makeCacheWritable = true;
 
