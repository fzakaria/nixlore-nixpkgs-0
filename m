From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/87] python3Packages.sharkiq: migrate to finalAttrs
Date: Mon, 20 Jul 2026 10:40:15 +0000
Message-ID: <543801.patch.687cf4084732@nixpkgs.nixlore.dev>
In-Reply-To: <543801@nixpkgs.nixlore.dev>
References: <543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543801/commits/687cf4084732218aa6ba03ac3c134906e4eaac0c
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sharkiq/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sharkiq/default.nix b/pkgs/development/python-modules/sharkiq/default.nix
index af38902180b4..105e3b90424f 100644
--- a/pkgs/development/python-modules/sharkiq/default.nix
+++ b/pkgs/development/python-modules/sharkiq/default.nix
@@ -9,7 +9,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sharkiq";
   version = "1.5.1";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "JeffResc";
     repo = "sharkiq";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-24/cJJ4RaM6twVorJ0pQ/LDHZBTP/rxCiwNozNLS82M=";
   };
 
@@ -45,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python API for Shark IQ robots";
     homepage = "https://github.com/JeffResc/sharkiq";
-    changelog = "https://github.com/JeffResc/sharkiq/releases/tag/${src.tag}";
+    changelog = "https://github.com/JeffResc/sharkiq/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
