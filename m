From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/nixUnitVersions: init
Date: Sat, 25 Apr 2026 08:52:20 +0000
Message-ID: <513312.patch.03749ccbfe4a@nixpkgs.nixlore.dev>
In-Reply-To: <513312@nixpkgs.nixlore.dev>
References: <513312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513312/commits/03749ccbfe4a886671c347940e872527865c6119
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to add more nix-unit versions. Over time adding all supported
nix-versions.

Motivation: replacing the lib tests modules.sh with a
proper testing utility such as nix-unit. Need to test every nix
version, which means we need nix-unit for every nix version for
equivalent testing.
---
 pkgs/by-name/ni/nix-unit/package.nix  |  9 +++------
 pkgs/by-name/ni/nix-unit/versions.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 18 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-unit/versions.nix

diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
index 0ca2f0644bf1..c4825e2d0225 100644
--- a/pkgs/by-name/ni/nix-unit/package.nix
+++ b/pkgs/by-name/ni/nix-unit/package.nix
@@ -12,13 +12,10 @@
   nlohmann_json,
   pkg-config,
   fetchFromGitHub,
+  # Override to link nix-unit against a different Nix version; must
+  # expose nix-main, nix-store, nix-expr, nix-cmd, nix-flake.
+  nixComponents ? nixVersions.nixComponents_2_30,
 }:
-let
-  # We pin the nix version to a known working one here as upgrades can likely break the build.
-  # Since the nix language is rather stable we don't always need to have the latest and greatest for unit tests
-  # On each update of nix unit we should re-evaluate what version we need.
-  nixComponents = nixVersions.nixComponents_2_30;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nix-unit";
   version = "2.30.0";
diff --git a/pkgs/by-name/ni/nix-unit/versions.nix b/pkgs/by-name/ni/nix-unit/versions.nix
new file mode 100644
index 000000000000..e9526c7cc6e0
--- /dev/null
+++ b/pkgs/by-name/ni/nix-unit/versions.nix
@@ -0,0 +1,13 @@
+{
+  nix-unit,
+  nixVersions,
+}:
+
+# nix-unit linked against different Nix releases.
+# This will get populated over time with nix-unit compiled against all nix versions that nixpkgs supports
+
+{
+  nix_2_30 = nix-unit.override {
+    nixComponents = nixVersions.nixComponents_2_30;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86c043c419e6..7df3e9115024 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11869,6 +11869,8 @@ with pkgs;
     }
   );
 
+  nixUnitVersions = recurseIntoAttrs (callPackage ../by-name/ni/nix-unit/versions.nix { });
+
   nix = nixVersions.stable;
 
   nixStatic = pkgsStatic.nix;
