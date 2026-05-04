From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oscpy: drop patch already included in upstream
Date: Mon, 04 May 2026 15:20:09 +0000
Message-ID: <516545.patch.baca0d8479d1@nixpkgs.nixlore.dev>
In-Reply-To: <516545@nixpkgs.nixlore.dev>
References: <516545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516545/commits/baca0d8479d1ea56040336acdbe7cf29a1c09925
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oscpy/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/oscpy/default.nix b/pkgs/development/python-modules/oscpy/default.nix
index 6b6b727c613b..11687fbece99 100644
--- a/pkgs/development/python-modules/oscpy/default.nix
+++ b/pkgs/development/python-modules/oscpy/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
 }:
 
@@ -18,15 +17,6 @@ buildPythonPackage rec {
     hash = "sha256-sumpJ2y9lpd0UhQjk4zVDp3SipBwh3NBkJ3dqWs18IE=";
   };
 
-  patches = [
-    # Fix flaky tests with kivy/oscpy#67 - https://github.com/kivy/oscpy/pull/67
-    (fetchpatch {
-      name = "improve-reliability-of-test_intercept_errors.patch";
-      url = "https://github.com/kivy/oscpy/commit/2bc114a97692aef28f8b84d52d0d5a41554a7d93.patch";
-      hash = "sha256-iT7cB3ChWD1o0Zx7//Czkk8TaU1oTU1pRQWvPeIpeWY=";
-    })
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "oscpy" ];
