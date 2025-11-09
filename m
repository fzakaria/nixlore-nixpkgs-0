From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-npm-deps: add support for `npm-shrinkwrap.json`
Date: Sun, 09 Nov 2025 15:34:19 +0000
Message-ID: <460084.patch.5b74cebfbc61@nixpkgs.nixlore.dev>
In-Reply-To: <460084@nixpkgs.nixlore.dev>
References: <460084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460084/commits/5b74cebfbc61aa7fc528ae285217236036336a20
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-npm-deps/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index 1f5ea5a5f17b..997de7becd4a 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -242,12 +242,16 @@
         buildPhase = ''
           runHook preBuild
 
-          if [[ ! -e package-lock.json ]]; then
+          if [[ -f npm-shrinkwrap.json ]]; then
+            local -r srcLockfile="npm-shrinkwrap.json"
+          elif [[ -f package-lock.json ]]; then
+            local -r srcLockfile="package-lock.json"
+          else
             echo
-            echo "ERROR: The package-lock.json file does not exist!"
+            echo "ERROR: No lock file!"
             echo
-            echo "package-lock.json is required to make sure that npmDepsHash doesn't change"
-            echo "when packages are updated on npm."
+            echo "package-lock.json or npm-shrinkwrap.json is required to make sure"
+            echo "that npmDepsHash doesn't change when packages are updated on npm."
             echo
             echo "Hint: You can copy a vendored package-lock.json file via postPatch."
             echo
@@ -255,7 +259,7 @@
             exit 1
           fi
 
-          prefetch-npm-deps package-lock.json $out
+          prefetch-npm-deps $srcLockfile $out
 
           runHook postBuild
         '';
