From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meerk40t: fix tests with numpy 2.3
Date: Mon, 09 Nov 2026 18:38:28 +0000
Message-ID: <585623.patch.f80a1d71ca45@nixpkgs.nixlore.dev>
In-Reply-To: <585623@nixpkgs.nixlore.dev>
References: <585623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585623/commits/f80a1d71ca455965fbc5ed4c49df7417b6f92d67
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../by-name/me/meerk40t/numpy-2.3-cross.patch | 39 +++++++++++++++++++
 pkgs/by-name/me/meerk40t/package.nix          |  3 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/me/meerk40t/numpy-2.3-cross.patch

diff --git a/pkgs/by-name/me/meerk40t/numpy-2.3-cross.patch b/pkgs/by-name/me/meerk40t/numpy-2.3-cross.patch
new file mode 100644
index 000000000000..dba66e42306c
--- /dev/null
+++ b/pkgs/by-name/me/meerk40t/numpy-2.3-cross.patch
@@ -0,0 +1,39 @@
+--- a/meerk40t/tools/geomstr.py
++++ b/meerk40t/tools/geomstr.py
+@@ -126,6 +126,18 @@
+         return self.geomstr.bbox(mx)
+ 
+ 
++def _cross_2d(a, b):
++    """
++    2D scalar cross product (z-component), broadcasting over the last axis.
++
++    NumPy 2.3 removed support for 2-dimensional inputs to ``np.cross``; this
++    helper replaces those calls.
++    """
++    a = np.asarray(a)
++    b = np.asarray(b)
++    return a[..., 0] * b[..., 1] - a[..., 1] * b[..., 0]
++
++
+ def triangle_area(p1, p2, p3):
+     """
+     calculates the area of a triangle given its vertices
+@@ -4847,7 +4859,7 @@
+         """
+ 
+         def process(S, P, a, b):
+-            signed_dist = np.cross(S[P] - S[a], S[b] - S[a])
++            signed_dist = _cross_2d(S[P] - S[a], S[b] - S[a])
+             K = [i for s, i in zip(signed_dist, P) if s > 0 and i != a and i != b]
+ 
+             if len(K) == 0:
+@@ -5475,7 +5487,7 @@
+             if line_length == 0:
+                 return np.linalg.norm(points - start, axis=-1)
+             if line.size == 2:
+-                return abs(np.cross(line, start - points)) / line_length  # 2D case
++                return abs(_cross_2d(line, start - points)) / line_length  # 2D case
+             return (
+                 abs(np.linalg.norm(np.cross(line, start - points), axis=-1))
+                 / line_length
diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
index 381179bdda36..eca8b73e30ca 100644
--- a/pkgs/by-name/me/meerk40t/package.nix
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -20,6 +20,9 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-KvXX4s+oKj7nksQyb4U827A2JQ1z6hwrBxBAg4RfW8s=";
   };
 
+  # https://github.com/meerk40t/MeerK40t/pull/3247 adapted to the moved file; remove with the next release
+  patches = [ ./numpy-2.3-cross.patch ];
+
   nativeBuildInputs = [
     wrapGAppsHook3
   ]
