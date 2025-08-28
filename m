From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncserial: unstable-2022-06-10 -> 1.0
Date: Thu, 28 Aug 2025 22:09:21 +0000
Message-ID: <438055.patch.d876fdba04a6@nixpkgs.nixlore.dev>
In-Reply-To: <438055@nixpkgs.nixlore.dev>
References: <438055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438055/commits/d876fdba04a69499a1cccec7eb9eefe84d76dc5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncserial/default.nix    | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/asyncserial/default.nix b/pkgs/development/python-modules/asyncserial/default.nix
index 2eab95bd4dfb..562ce983e270 100644
--- a/pkgs/development/python-modules/asyncserial/default.nix
+++ b/pkgs/development/python-modules/asyncserial/default.nix
@@ -2,29 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pyserial,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "asyncserial";
-  version = "unstable-2022-06-10";
-  format = "setuptools";
+  version = "1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-labs";
     repo = "asyncserial";
-    rev = "446559fec892a556876b17d17f182ae9647d5952";
-    hash = "sha256-WExmgh55sTH2w7wV3i96J1F1FN7L5rX3L/Ayvt2Kw/g=";
+    tag = version;
+    hash = "sha256-ZHzgJnbsDVxVcp09LXq9JZp46+dorgdP8bAiTB59K28=";
   };
 
-  propagatedBuildInputs = [ pyserial ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
 
   pythonImportsCheck = [ "asyncserial" ];
 
-  meta = with lib; {
+  meta = {
     description = "asyncio support for pyserial";
     homepage = "https://github.com/m-labs/asyncserial";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ doronbehar ];
   };
 }
