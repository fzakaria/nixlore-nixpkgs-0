From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dapl-native: migrate override to by-name
Date: Sun, 12 Apr 2026 01:35:47 +0000
Message-ID: <509148.patch.d426772bade5@nixpkgs.nixlore.dev>
In-Reply-To: <509148@nixpkgs.nixlore.dev>
References: <509148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509148/commits/d426772bade5a4f0cac0d88a34be737c695fba2b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dapl-native/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix         | 5 -----
 2 files changed, 9 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/da/dapl-native/package.nix

diff --git a/pkgs/by-name/da/dapl-native/package.nix b/pkgs/by-name/da/dapl-native/package.nix
new file mode 100644
index 000000000000..50c1d3d40c7d
--- /dev/null
+++ b/pkgs/by-name/da/dapl-native/package.nix
@@ -0,0 +1,9 @@
+{
+  dapl,
+  graalvmPackages,
+}:
+
+dapl.override {
+  buildNativeImage = true;
+  jdk = graalvmPackages.graalvm-ce;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f38e3b05ce4..7fb4a96c69ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1944,11 +1944,6 @@ with pkgs;
 
   gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
 
-  dapl-native = callPackage ../development/interpreters/dzaima-apl {
-    buildNativeImage = true;
-    jdk = graalvmPackages.graalvm-ce;
-  };
-
   gnucap-full = gnucap.withPlugins (p: [ p.verilog ]);
 
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
