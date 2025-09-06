From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isl_0_27: init at 0.27
Date: Sat, 06 Sep 2025 04:56:01 +0000
Message-ID: <440585.patch.49e06b12d99e@nixpkgs.nixlore.dev>
In-Reply-To: <440585@nixpkgs.nixlore.dev>
References: <440585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440585/commits/49e06b12d99edff3737d4ab45cba9394b034422a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://groups.google.com/g/isl-announce/c/GkHKH-nVWw8
- https://groups.google.com/g/isl-announce/c/_yQ27dRgf7w
- https://groups.google.com/g/isl-announce/c/8lpal5tZdgU
---
 pkgs/development/libraries/isl/0.27.0.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/libraries/isl/0.27.0.nix

diff --git a/pkgs/development/libraries/isl/0.27.0.nix b/pkgs/development/libraries/isl/0.27.0.nix
new file mode 100644
index 000000000000..8b798c05cdd7
--- /dev/null
+++ b/pkgs/development/libraries/isl/0.27.0.nix
@@ -0,0 +1,11 @@
+import ./generic.nix rec {
+  version = "0.27";
+  urls = [
+    "mirror://sourceforge/libisl/isl-${version}.tar.xz"
+    "https://libisl.sourceforge.io/isl-${version}.tar.xz"
+  ];
+  sha256 = "sha256-bYurtZ57Zy6Mt4cOh08/e4E7bgDmrz+LBPdXmWVkPVw=";
+  configureFlags = [
+    "--with-gcc-arch=generic" # don't guess -march=/mtune=
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a22e6e96f0d..673a346063f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3223,11 +3223,13 @@ with pkgs;
       isl_0_20 = callPackage ../development/libraries/isl/0.20.0.nix { };
       isl_0_23 = callPackage ../development/libraries/isl/0.23.0.nix { };
       isl_0_24 = callPackage ../development/libraries/isl/0.24.0.nix { };
+      isl_0_27 = callPackage ../development/libraries/isl/0.27.0.nix { };
     })
     isl
     isl_0_20
     isl_0_23
     isl_0_24
+    isl_0_27
     ;
 
   jackett = callPackage ../servers/jackett { };
