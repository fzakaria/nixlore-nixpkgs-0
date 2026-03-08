From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycambia: 0.1.0 -> 0.2.0
Date: Sun, 08 Mar 2026 16:18:22 +0000
Message-ID: <497942.patch.d8bc4900b439@nixpkgs.nixlore.dev>
In-Reply-To: <497942@nixpkgs.nixlore.dev>
References: <497942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497942/commits/d8bc4900b439ebd615e6c1c97ff4bf66b55cb131
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycambia/default.nix       | 27 +++++--------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pycambia/default.nix b/pkgs/development/python-modules/pycambia/default.nix
index 2e23a766570a..9501585b0931 100644
--- a/pkgs/development/python-modules/pycambia/default.nix
+++ b/pkgs/development/python-modules/pycambia/default.nix
@@ -2,39 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   openssl,
   pkg-config,
   pytestCheckHook,
   rustPlatform,
 }:
-let
-  cargoLockPatch = (
-    fetchpatch {
-      name = "cargo.lock.patch";
-      url = "https://github.com/KyokoMiki/pycambia/commit/00446e13c20a461c323b119e16f3f57489ba662d.patch";
-      hash = "sha256-N7F67VRxfndoN8NllmGKEePOh3mgbjlNaToUvxh+IrE=";
-    }
-  );
-in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pycambia";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyokoMiki";
     repo = "pycambia";
-    tag = version;
-    hash = "sha256-ZflLy6Qa4tBlPZkTya3ELu463qcnRcMS57a6FfHpSNE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5UHWAIR+qo16UUsi9D0e6W8UmQ4HUujNWLfJpyIrCUI=";
   };
 
-  patches = [ cargoLockPatch ];
-
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = "sha256-jmdf+Idg9PR4jgZ7bexPsAyGj86vGxLseTWXnhzP7+E=";
-    patches = [ cargoLockPatch ];
+    inherit (finalAttrs) src;
+    hash = "sha256-w7n/W7PDC3+DPCb//X462mowhEPw0k3HA1raAeu4t/c=";
   };
 
   buildInputs = [ openssl ];
@@ -55,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ undefined-landmark ];
   };
-}
+})
