From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.yourdfpy: migrate to finalAttrs
Date: Sat, 24 Jan 2026 02:23:10 +0000
Message-ID: <483242.patch.076b3287ce79@nixpkgs.nixlore.dev>
In-Reply-To: <483242@nixpkgs.nixlore.dev>
References: <483242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483242/commits/076b3287ce79b7587210ee21e73f11b9ace9f0ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yourdfpy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yourdfpy/default.nix b/pkgs/development/python-modules/yourdfpy/default.nix
index d1b8bdda4a2e..625b2dbee0bb 100644
--- a/pkgs/development/python-modules/yourdfpy/default.nix
+++ b/pkgs/development/python-modules/yourdfpy/default.nix
@@ -19,7 +19,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "yourdfpy";
   version = "0.0.60";
   pyproject = true;
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "clemense";
     repo = "yourdfpy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tXFrwtxjLvHNxT/MhrAiV2CGcbKj1JRi/Yo8Qt6UBfk=";
   };
 
@@ -55,9 +55,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python parser for URDFs";
     homepage = "https://github.com/clemense/yourdfpy/";
-    changelog = "https://github.com/clemense/yourdfpy/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/clemense/yourdfpy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nim65s ];
     mainProgram = "yourdfpy";
   };
-}
+})
