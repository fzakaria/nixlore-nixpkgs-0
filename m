From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.karton-autoit-ripper: migrate to finalAttrs
Date: Sun, 22 Nov 2026 09:35:07 +0000
Message-ID: <591666.patch.85e5e657f0de@nixpkgs.nixlore.dev>
In-Reply-To: <591666@nixpkgs.nixlore.dev>
References: <591666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591666/commits/85e5e657f0de2119f6efa7c4dd68d2134a0f99d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-autoit-ripper/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/karton-autoit-ripper/default.nix b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
index 0da56c7be692..d70c03fc8001 100644
--- a/pkgs/development/python-modules/karton-autoit-ripper/default.nix
+++ b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
@@ -9,7 +9,7 @@
   regex,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "karton-autoit-ripper";
   version = "1.2.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-autoit-ripper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-D+M3JsIN8LUWg8GVweEzySHI7KaBb6cNHHn4pXoq55M=";
   };
 
@@ -46,8 +46,8 @@ buildPythonPackage rec {
     description = "AutoIt script ripper for Karton framework";
     mainProgram = "karton-autoit-ripper";
     homepage = "https://github.com/CERT-Polska/karton-autoit-ripper";
-    changelog = "https://github.com/CERT-Polska/karton-autoit-ripper/releases/tag/v${version}";
+    changelog = "https://github.com/CERT-Polska/karton-autoit-ripper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
