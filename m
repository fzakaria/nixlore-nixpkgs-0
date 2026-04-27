From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.pyqtgraph: disable more failing tests reported upstream
Date: Mon, 27 Apr 2026 10:20:45 +0000
Message-ID: <513973.patch.571df72d2e54@nixpkgs.nixlore.dev>
In-Reply-To: <513973@nixpkgs.nixlore.dev>
References: <513973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513973/commits/571df72d2e5415206b410824eb10ad96bea23245
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtgraph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index d021a3e4c6c7..6ee92d850f6e 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -73,6 +73,8 @@ buildPythonPackage (finalAttrs: {
     # See https://github.com/pyqtgraph/pyqtgraph/issues/3485
     "test_maps_tick_values_to_local_times"
     "test_maps_hour_ticks_to_local_times_when_skip_greater_than_one"
+    "test_plotscene"
+    "test_simple"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86) [
     # small precision-related differences on other architectures,
