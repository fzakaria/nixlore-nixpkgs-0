From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xpybutil: modernize
Date: Sat, 20 Jun 2026 16:32:02 +0000
Message-ID: <533653.patch.f754bb9d1dc6@nixpkgs.nixlore.dev>
In-Reply-To: <533653@nixpkgs.nixlore.dev>
References: <533653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533653/commits/f754bb9d1dc668845a6596626708cd833062f393
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xpybutil/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index aed7fed7ce80..f8c696f41781 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -7,17 +7,19 @@
   pillow,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xpybutil";
   version = "0.0.6";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   # Pypi only offers a wheel
   src = fetchFromGitHub {
     owner = "BurntSushi";
     repo = "xpybutil";
-    rev = version;
-    sha256 = "17gbqq955fcl29aayn8l0x14azc60cxgkvdxblz9q8x3l50w0xpg";
+    tag = finalAttrs.version;
+    hash = "sha256-73bAQaGjI5w+Xb3t+ToDhn1FQgcUWa9UEpS5UhLG650=";
   };
 
   build-system = [ setuptools ];
@@ -41,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [ artturin ];
   };
-}
+})
