From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: fix build with boost 1.89
Date: Thu, 19 Feb 2026 20:41:03 +0000
Message-ID: <492238.patch.03273f6ad1b6@nixpkgs.nixlore.dev>
In-Reply-To: <492238@nixpkgs.nixlore.dev>
References: <492238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492238/commits/03273f6ad1b633500a605f95095eb3f9e7bace4e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding `Boost::system` fails because the stub compiled library of
Boost.System, which has been a header-only library since 1.69, was
removed in 1.89 [1].

Also, the link interface of libLAS contains `Boost::serialization`
as a dependency, so we need to add that to `boost_components`.

[1] https://www.boost.org/releases/1.89.0/
---
 pkgs/development/libraries/vtk/boost-1.89.patch | 13 +++++++++++++
 pkgs/development/libraries/vtk/default.nix      | 10 ++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/vtk/boost-1.89.patch

diff --git a/pkgs/development/libraries/vtk/boost-1.89.patch b/pkgs/development/libraries/vtk/boost-1.89.patch
new file mode 100644
index 000000000000..3ca89ec093cd
--- /dev/null
+++ b/pkgs/development/libraries/vtk/boost-1.89.patch
@@ -0,0 +1,13 @@
+diff --git a/IO/LAS/CMakeLists.txt b/IO/LAS/CMakeLists.txt
+index aa5b7d6ed4..d67d4326c4 100644
+--- a/IO/LAS/CMakeLists.txt
++++ b/IO/LAS/CMakeLists.txt
+@@ -15,7 +15,7 @@ if (libLAS_VERSION VERSION_LESS "1.8.2" OR
+       iostreams program_options serialization thread)
+   else ()
+     set(boost_components
+-      program_options thread system iostreams filesystem)
++      program_options thread serialization iostreams filesystem)
+   endif ()
+   vtk_module_find_package(PRIVATE_IF_SHARED
+     PACKAGE Boost
diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
index 43a54152f3da..4649fc300125 100644
--- a/pkgs/development/libraries/vtk/default.nix
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -9,5 +9,15 @@ in
   vtk_9_5 = mkVtk {
     version = "9.5.2";
     sourceSha256 = "sha256-zuZLmNJw/3MC2vHvE0WN/11awey0XUdyODX399ViyYk=";
+    patches = [
+      # Finding `Boost::system` fails because the stub compiled library of
+      # Boost.System, which has been a header-only library since 1.69, was
+      # removed in 1.89.
+      # See https://www.boost.org/releases/1.89.0/ for details.
+      #
+      # Also, the link interface of libLAS contains `Boost::serialization`
+      # as a dependency, so we need to add that to `boost_components`.
+      ./boost-1.89.patch
+    ];
   };
 }
