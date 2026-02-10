From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiostreammagic: migrate to finalAttrs
Date: Tue, 10 Feb 2026 23:09:35 +0000
Message-ID: <489235.patch.794a6c4d1246@nixpkgs.nixlore.dev>
In-Reply-To: <489235@nixpkgs.nixlore.dev>
References: <489235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489235/commits/794a6c4d1246f6c2105271ef4b38ee135d313040
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiostreammagic/default.nix         | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiostreammagic/default.nix b/pkgs/development/python-modules/aiostreammagic/default.nix
index b0c79c0364e0..f9d59777dd71 100644
--- a/pkgs/development/python-modules/aiostreammagic/default.nix
+++ b/pkgs/development/python-modules/aiostreammagic/default.nix
@@ -6,21 +6,18 @@
   mashumaro,
   orjson,
   poetry-core,
-  pythonOlder,
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiostreammagic";
   version = "2.12.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "noahhusby";
     repo = "aiostreammagic";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-CctTyRaJ8lVIniVEc+SmGk+UxW8pcAzhqzrqj1WtIwY=";
   };
 
@@ -41,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for interfacing with Cambridge Audio/Stream Magic compatible streamers";
     homepage = "https://github.com/noahhusby/aiostreammagic";
-    changelog = "https://github.com/noahhusby/aiostreammagic/releases/tag/${version}";
+    changelog = "https://github.com/noahhusby/aiostreammagic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
