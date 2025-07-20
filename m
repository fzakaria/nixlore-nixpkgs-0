From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deviceTree.applyOverlays: Add remaining type annotations
Date: Sun, 20 Jul 2025 02:40:37 +0000
Message-ID: <426809.patch.673d3bade929@nixpkgs.nixlore.dev>
In-Reply-To: <426809@nixpkgs.nixlore.dev>
References: <426809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426809/commits/673d3bade9298978cece2d5fe03ed802726657eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add remaining type annotations to apply_overlays.py.

(cherry picked from commit b2749287abc3a288c089c1a51ce6e23d1d8e344f)
---
 pkgs/os-specific/linux/device-tree/apply_overlays.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
index 035433adc512..8b9f6f33dc3e 100644
--- a/pkgs/os-specific/linux/device-tree/apply_overlays.py
+++ b/pkgs/os-specific/linux/device-tree/apply_overlays.py
@@ -15,16 +15,16 @@ class Overlay:
     dtbo_file: Path
 
     @cached_property
-    def fdt(self):
+    def fdt(self) -> Fdt:
         with self.dtbo_file.open("rb") as fd:
             return Fdt(fd.read())
 
     @cached_property
-    def compatible(self):
+    def compatible(self) -> set[str]:
         return get_compatible(self.fdt)
 
 
-def get_compatible(fdt):
+def get_compatible(fdt) -> set[str]:
     root_offset = fdt.path_offset("/")
 
     try:
