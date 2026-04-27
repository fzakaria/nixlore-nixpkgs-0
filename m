From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.pkgs.pyqtgraph: report upstream test failures
Date: Mon, 27 Apr 2026 10:20:44 +0000
Message-ID: <513973.patch.65e2571652b3@nixpkgs.nixlore.dev>
In-Reply-To: <513973@nixpkgs.nixlore.dev>
References: <513973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513973/commits/65e2571652b349daa90a6da5068f0949f09616f9
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fixup to commit bb5507a274d41dbc79103a6b75e5c8967b75f54c
---
 pkgs/development/python-modules/pyqtgraph/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index 56797da56352..d021a3e4c6c7 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -70,10 +70,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # ZeroDivisionError: float division by zero
+    # See https://github.com/pyqtgraph/pyqtgraph/issues/3485
     "test_maps_tick_values_to_local_times"
     "test_maps_hour_ticks_to_local_times_when_skip_greater_than_one"
-
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86) [
     # small precision-related differences on other architectures,
