From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pyshark: disable on python>=3.14
Date: Mon, 13 Apr 2026 18:13:33 +0000
Message-ID: <509656.patch.194010e6cb1f@nixpkgs.nixlore.dev>
In-Reply-To: <509656@nixpkgs.nixlore.dev>
References: <509656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509656/commits/194010e6cb1fdac0ae2054ffb9d5f0208bc88c10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshark/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index c27919024943..64db47763f55 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # patches
@@ -28,6 +29,10 @@ buildPythonPackage (finalAttrs: {
   version = "0.6";
   pyproject = true;
 
+  # Almost all tests fail with:
+  # RuntimeError: There is no current event loop in thread 'MainThread'
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "KimiNewt";
     repo = "pyshark";
