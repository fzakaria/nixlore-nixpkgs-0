From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: drop build-only re2 leftovers from closure
Date: Sat, 28 Nov 2026 22:58:10 +0000
Message-ID: <594768.patch.3989c2292481@nixpkgs.nixlore.dev>
In-Reply-To: <594768@nixpkgs.nixlore.dev>
References: <594768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594768/commits/3989c22924815503db87d4e6bd928f20869e3e72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The re2 build files and node-gyp kept references to python3, pnpm and
nodejs-slim of another version, growing the closure from 472M to 718M.

(cherry picked from commit 00369d1d0e7b390d0113237fbeda068d8edf8803)
---
 pkgs/by-name/re/renovate/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 674694dc4d5e..a3797f88f0ca 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -72,12 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
   # new native dependencies could bloat up binary size.
   + ''
     pnpm rebuild
-    rm -rf node_modules/.pnpm/re2*/node_modules/re2/build/Release/{obj.target,.deps} \
-      node_modules/.pnpm/re2*/node_modules/re2/vendor
-
     pnpm build
     pnpm prune --prod --ignore-scripts
 
+    # re2 only needs its compiled addon at runtime, the rest of its build output
+    # and node-gyp reference python3, pnpm and nodejs-slim
+    re2=$(echo node_modules/.pnpm/re2@*/node_modules/re2)
+    find $re2/build -mindepth 1 ! -path $re2/build/Release ! -path $re2/build/Release/re2.node -delete
+    rm -r $re2/vendor $re2/../node-gyp node_modules/.pnpm/{node-gyp@*,node_modules/node-gyp}
+
     runHook postBuild
   '';
 
@@ -111,6 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  disallowedRequisites = [
+    python3
+    pnpm
+    pnpm.nodejs-slim
+  ];
+
   meta = {
     description = "Cross-platform Dependency Automation by Mend.io";
     homepage = "https://github.com/renovatebot/renovate";
