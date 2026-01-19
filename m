From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/47] python3Packages.abjad: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:07 +0000
Message-ID: <481668.patch.2039a97de389@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/2039a97de389ff1174e8d88f7922bfa28eb58a65
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/abjad/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
index 4f89767c1b7a..495db053a0d8 100644
--- a/pkgs/development/python-modules/abjad/default.nix
+++ b/pkgs/development/python-modules/abjad/default.nix
@@ -5,7 +5,6 @@
   ply,
   roman,
   uqbar,
-  pythonOlder,
   pythonAtLeast,
   pytestCheckHook,
   lilypond,
@@ -19,7 +18,7 @@ buildPythonPackage rec {
 
   # see issue upstream indicating Python 3.12 support will come
   # with version 3.20: https://github.com/Abjad/abjad/issues/1574
-  disabled = pythonOlder "3.10" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
