From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ifcopenshell: fix build with boost 1.91
Date: Sun, 13 Sep 2026 21:42:01 +0000
Message-ID: <563014.patch.2664acf7876c@nixpkgs.nixlore.dev>
In-Reply-To: <563014@nixpkgs.nixlore.dev>
References: <563014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563014/commits/2664acf7876c5e5b8f520875345fb92f1e39939c
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost 1.91 rewrote boost::optional and its converting constructor is
now unconditionally explicit, breaking the aggregate brace-init of the
radius member in the profile_point structs in src/ifcgeom. Switch those
members to std::optional, which keeps a non-explicit converting
constructor, so all call sites compile unchanged.

Fixes https://github.com/NixOS/nixpkgs/issues/562782

Assisted-by: Claude Code (claude-fable-5)
---
 .../ifcopenshell/boost-1.91-optional.patch    | 38 +++++++++++++++++++
 .../python-modules/ifcopenshell/default.nix   |  3 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ifcopenshell/boost-1.91-optional.patch

diff --git a/pkgs/development/python-modules/ifcopenshell/boost-1.91-optional.patch b/pkgs/development/python-modules/ifcopenshell/boost-1.91-optional.patch
new file mode 100644
index 000000000000..41cd77e53b07
--- /dev/null
+++ b/pkgs/development/python-modules/ifcopenshell/boost-1.91-optional.patch
@@ -0,0 +1,38 @@
+boost 1.91 rewrote boost::optional and made its converting constructor
+unconditionally explicit, breaking aggregate brace-init of the radius
+member in the profile_point structs. std::optional (C++17) keeps the
+non-explicit converting constructor, so call sites compile unchanged.
+
+--- a/src/ifcgeom/profile_helper.h
++++ b/src/ifcgeom/profile_helper.h
+@@ -1,6 +1,8 @@
+ #ifndef PROFILE_HELPER_H
+ #define PROFILE_HELPER_H
+ 
++#include <optional>
++
+ #include "taxonomy.h"
+ 
+ namespace ifcopenshell {
+@@ -8,18 +10,18 @@
+ 	namespace geometry {
+ 		struct profile_point {
+ 			std::array<double, 2> xy;
+-			boost::optional<double> radius;
++			std::optional<double> radius;
+ 		};
+ 
+ 		struct profile_point_with_edges {
+ 			Eigen::Vector2d xy;
+-			boost::optional<double> radius;
++			std::optional<double> radius;
+ 			taxonomy::edge::ptr previous, next;
+ 		};
+ 
+ 		struct profile_point_with_edges_3d {
+ 			Eigen::Vector3d xy;
+-			boost::optional<double> radius;
++			std::optional<double> radius;
+ 			taxonomy::edge::ptr previous, next;
+ 		};
+ 
diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index c411a633c33f..0beec24d324e 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage rec {
       url = "https://github.com/IfcOpenShell/IfcOpenShell/commit/88b861737c7c206d0e7307f90d37467e9585515c.patch";
       hash = "sha256-zMoQcBWRdtavL0xdsr53SqyG6CZoeon8/mmJhrw85lc=";
     })
+
+    # boost 1.91 made boost::optional's converting constructor explicit
+    ./boost-1.91-optional.patch
   ];
 
   nativeBuildInputs = [
