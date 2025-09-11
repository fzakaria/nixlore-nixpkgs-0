From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] linuxPackages_latest.systemtap: 5.2 -> 5.3
Date: Thu, 11 Sep 2025 16:38:15 +0000
Message-ID: <442086.patch.6fd9788f2c44@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/6fd9788f2c4427d74790b8e99f890ed179ce4c44
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://inbox.sourceware.org/systemtap/20250502190948.GA5932@redhat.com/T/#u
---
 .../tools/profiling/systemtap/default.nix     | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index 20a9d6d5d862..ad3144f2079b 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -2,7 +2,8 @@
   lib,
   runCommand,
   makeWrapper,
-  systemtap-unwrapped,
+  cpio,
+  boost,
   elfutils,
   kernel,
   gnumake,
@@ -12,8 +13,34 @@
 }:
 
 let
+  ## fetchgit info
+  url = "git://sourceware.org/git/systemtap.git";
+  rev = "release-${version}";
+  hash = "sha256-W9iJ+hyowqgeq1hGcNQbvPfHpqY0Yt2W/Ng/4p6asxc=";
+  version = "5.3";
+
   inherit (kernel) stdenv;
 
+  ## stap binaries
+  stapBuild = stdenv.mkDerivation {
+    pname = "systemtap";
+    inherit version;
+    src = fetchgit { inherit url rev hash; };
+    nativeBuildInputs = [
+      pkg-config
+      cpio
+      python3
+      python3.pkgs.setuptools
+    ];
+    buildInputs = [
+      boost
+      elfutils
+      gettext
+      python3
+    ];
+    enableParallelBuilding = true;
+  };
+
   ## symlink farm for --sysroot flag
   sysroot = runCommand "systemtap-sysroot-${kernel.version}" { } ''
     mkdir -p $out/boot $out/usr/lib/debug
