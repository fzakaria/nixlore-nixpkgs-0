From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-board-toolkit: use finalAttrs
Date: Wed, 25 Nov 2026 15:01:19 +0000
Message-ID: <593123.patch.073c9c39746b@nixpkgs.nixlore.dev>
In-Reply-To: <593123@nixpkgs.nixlore.dev>
References: <593123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593123/commits/073c9c39746b231690839823016b75f4742db613
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adafruit-board-toolkit/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-board-toolkit/default.nix b/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
index 973bfc07193a..ab304c2b7e9f 100644
--- a/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
+++ b/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
@@ -10,7 +10,7 @@
   pyserial,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "adafruit-board-toolkit";
   version = "1.1.2";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_Board_Toolkit";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xpz4+dGFcO/R/aBHub00N0oFS4w0prJl304PnbUKvAI=";
   };
 
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "CircuitPython board identification and information";
     homepage = "https://github.com/adafruit/Adafruit_Board_Toolkit";
-    changelog = "https://github.com/adafruit/Adafruit_Board_Toolkit/releases/tag/${version}";
+    changelog = "https://github.com/adafruit/Adafruit_Board_Toolkit/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ talhaHavadar ];
   };
-}
+})
