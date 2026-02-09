From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.napari: disable on python 3.14
Date: Mon, 09 Feb 2026 11:17:11 +0000
Message-ID: <488696.patch.ab9a49b4c166@nixpkgs.nixlore.dev>
In-Reply-To: <488696@nixpkgs.nixlore.dev>
References: <488696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488696/commits/ab9a49b4c1660732199d88648593764f7b61fc04
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index bafe6f75bbca..725091b56a15 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
@@ -58,6 +59,10 @@ buildPythonPackage (finalAttrs: {
   version = "0.6.6";
   pyproject = true;
 
+  # napari uses pydantic v1 which is not compatible with python 3.14
+  # ValueError: '__slots__' in __slots__ conflicts with class variable
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
