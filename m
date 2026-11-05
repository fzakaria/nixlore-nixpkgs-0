From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.strenum: migrate to finalAttrs
Date: Thu, 05 Nov 2026 00:50:04 +0000
Message-ID: <583407.patch.b3be97962ea8@nixpkgs.nixlore.dev>
In-Reply-To: <583407@nixpkgs.nixlore.dev>
References: <583407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583407/commits/b3be97962ea8fd259aa676bc693c4b5eae843a85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strenum/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/strenum/default.nix b/pkgs/development/python-modules/strenum/default.nix
index 59779487bce0..3a824b682979 100644
--- a/pkgs/development/python-modules/strenum/default.nix
+++ b/pkgs/development/python-modules/strenum/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "strenum";
   version = "0.5.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "irgeek";
     repo = "StrEnum";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TnCyMDMPEqFiNrLsgmIX47l7RYU8UFo5p/bqJTzjPmI=";
   };
 
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for enum that inherits from str";
     homepage = "https://github.com/irgeek/StrEnum";
-    changelog = "https://github.com/irgeek/StrEnum/releases/tag/v${version}";
+    changelog = "https://github.com/irgeek/StrEnum/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
