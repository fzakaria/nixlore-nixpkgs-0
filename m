From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/69] python3Packages.kicad-python: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:08 +0000
Message-ID: <476981.patch.efe4fcb63b2b@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/efe4fcb63b2bf40acbbeeb128bd54cb8d67d2165
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kicad-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kicad-python/default.nix b/pkgs/development/python-modules/kicad-python/default.nix
index 3344a073b448..b0c3eb382e73 100644
--- a/pkgs/development/python-modules/kicad-python/default.nix
+++ b/pkgs/development/python-modules/kicad-python/default.nix
@@ -13,7 +13,7 @@
   pythonOlder,
   typing-extensions,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kicad-python";
   version = "0.4.0";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "kicad/code";
     repo = "kicad-python";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-M2vJ/lSwc1XjrG661ayNIOZKJitmy/UPM2SesQI1xYE=";
     fetchSubmodules = true;
   };
@@ -67,4 +67,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
