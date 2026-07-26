From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgconf-unwrapped: disable auto-updates
Date: Sun, 26 Jul 2026 00:21:26 +0000
Message-ID: <545802.patch.70f3b9dd8a21@nixpkgs.nixlore.dev>
In-Reply-To: <545802@nixpkgs.nixlore.dev>
References: <545802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545802/commits/70f3b9dd8a21facf07c9e406f30bc5d70a704d65
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates happen through the libpkgconf package
---
 pkgs/by-name/pk/pkgconf-unwrapped/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix               | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pk/pkgconf-unwrapped/package.nix

diff --git a/pkgs/by-name/pk/pkgconf-unwrapped/package.nix b/pkgs/by-name/pk/pkgconf-unwrapped/package.nix
new file mode 100644
index 000000000000..fc97103b87b0
--- /dev/null
+++ b/pkgs/by-name/pk/pkgconf-unwrapped/package.nix
@@ -0,0 +1,6 @@
+{
+  libpkgconf,
+  ...
+}@args:
+# nixpkgs-update: no auto update
+libpkgconf.override (removeAttrs args [ "libpkgconf" ])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df4931b1f0e..07ccfaff2590 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5257,8 +5257,6 @@ with pkgs;
 
   pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
 
-  pkgconf-unwrapped = libpkgconf;
-
   pkgconf = callPackage ../build-support/pkg-config-wrapper {
     pkg-config = pkgconf-unwrapped;
     baseBinName = "pkgconf";
