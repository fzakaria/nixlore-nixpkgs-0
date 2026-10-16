From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.detect-secrets: migrate to finalAttrs
Date: Fri, 16 Oct 2026 19:44:55 +0000
Message-ID: <574956.patch.16c3dd28b9c2@nixpkgs.nixlore.dev>
In-Reply-To: <574956@nixpkgs.nixlore.dev>
References: <574956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574956/commits/16c3dd28b9c235d306431ce96958e6d92e412e85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detect-secrets/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index d56c1e8b4cf7..9840805be3c6 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -17,7 +17,7 @@
   withWordList ? true,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "detect-secrets";
   version = "1.5.0";
   pyproject = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Yelp";
     repo = "detect-secrets";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-pNLAZUJhjZ3b01XaltJUJ9O7Blv6/pHQrRvURe7MJ5A=";
     leaveDotGit = true;
   };
@@ -36,8 +36,8 @@ buildPythonPackage rec {
     pyyaml
     requests
   ]
-  ++ lib.optionals withGibberish optional-dependencies.gibberish
-  ++ lib.optionals withWordList optional-dependencies.word_list;
+  ++ lib.optionals withGibberish finalAttrs.passthru.optional-dependencies.gibberish
+  ++ lib.optionals withWordList finalAttrs.passthru.optional-dependencies.word_list;
 
   optional-dependencies = {
     gibberish = [ gibberish-detector ];
@@ -82,8 +82,8 @@ buildPythonPackage rec {
   meta = {
     description = "Enterprise friendly way of detecting and preventing secrets in code";
     homepage = "https://github.com/Yelp/detect-secrets";
-    changelog = "https://github.com/Yelp/detect-secrets/releases/tag/${src.tag}";
+    changelog = "https://github.com/Yelp/detect-secrets/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
