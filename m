From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nanomq:_0.25.6_=E2=86=92_0.25.7?=
Date: Sat, 31 Oct 2026 09:02:50 +0000
Message-ID: <581313.patch.7e5dda5e0f3f@nixpkgs.nixlore.dev>
In-Reply-To: <581313@nixpkgs.nixlore.dev>
References: <581313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581313/commits/7e5dda5e0f3ffe5b214890c9348fb2768ad13ce8
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanomq/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
index fcf14a8353c0..4b38089e0946 100644
--- a/pkgs/by-name/na/nanomq/package.nix
+++ b/pkgs/by-name/na/nanomq/package.nix
@@ -50,13 +50,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanomq";
-  version = "0.25.6";
+  version = "0.25.7";
 
   src = fetchFromGitHub {
     owner = "nanomq";
     repo = "nanomq";
     tag = finalAttrs.version;
-    hash = "sha256-Ym57iLZFnmR7NErX8qE8I9ApNPC08Z437b3tWTeqcIw=";
+    hash = "sha256-TBzeXZYEkBwvL6A9IqOlFHnNixrJofrcLErIWMB0X+4=";
     fetchSubmodules = true;
   };
 
@@ -97,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
         jinja2
         requests
         paho-mqtt
+        legacy-cgi
+        websockets
       ]
     ))
   ];
@@ -109,11 +111,9 @@ stdenv.mkDerivation (finalAttrs: {
       # effectively distable this test because it is slow
       echo > .github/scripts/fuzzy_test.txt
 
-      # even with the correct paho-mqtt version these tests fail, suggesting
-      # websocket support is indeed broken
-      substituteInPlace .github/scripts/test.py \
-        --replace 'ws_test()' '#ws_test()' \
-        --replace 'ws_v5_test()' '#ws_v5_test()'
+      # ImportError: cannot import name 'T' from 're'
+      substituteInPlace .github/scripts/tls_v5_test.py \
+        --replace-fail "from re import S, T" ""
 
       PATH="$PATH:$out/bin" python .github/scripts/test.py
     )
