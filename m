From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OVMFFull: migrate overrides to by-name to reduce merge conflicts in all-packages.nix
Date: Tue, 03 Nov 2026 01:10:06 +0000
Message-ID: <582501.patch.12ded60574fc@nixpkgs.nixlore.dev>
In-Reply-To: <582501@nixpkgs.nixlore.dev>
References: <582501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582501/commits/12ded60574fccfc8a285c24b87dd94386fd7b3ae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/OVMFFull/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix      |  9 ---------
 2 files changed, 12 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ov/OVMFFull/package.nix

diff --git a/pkgs/by-name/ov/OVMFFull/package.nix b/pkgs/by-name/ov/OVMFFull/package.nix
new file mode 100644
index 000000000000..cb13fad53998
--- /dev/null
+++ b/pkgs/by-name/ov/OVMFFull/package.nix
@@ -0,0 +1,12 @@
+{
+  OVMF,
+  stdenv,
+}:
+
+OVMF.override {
+  secureBoot = true;
+  httpSupport = true;
+  tpmSupport = true;
+  tlsSupport = true;
+  msVarsTemplate = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4f210e00c7..c35fb20d46d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7157,15 +7157,6 @@ with pkgs;
 
   qboot = pkgsi686Linux.callPackage ../applications/virtualization/qboot { };
 
-  OVMFFull = callPackage ../applications/virtualization/OVMF {
-    inherit (python3Packages) pexpect;
-    secureBoot = true;
-    httpSupport = true;
-    tpmSupport = true;
-    tlsSupport = true;
-    msVarsTemplate = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64;
-  };
-
   inherit (import ../servers/sql/postgresql pkgs)
     postgresqlVersions
     postgresqlJitVersions
