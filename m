From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatrie: fix MinGW .exe symlink handling
Date: Fri, 02 Jan 2026 16:17:01 +0000
Message-ID: <476271.patch.66ca61ea8efe@nixpkgs.nixlore.dev>
In-Reply-To: <476271@nixpkgs.nixlore.dev>
References: <476271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476271/commits/66ca61ea8efe85f94a40d4b6f233265afe3ce139
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MinGW, executables are built with a .exe suffix but the install rules
create symlinks without it, which triggers noBrokenSymlinks failures.

Create MinGW-compatible shims/symlinks for trietool and allow Windows
platforms so pkgsCross.mingwW64 can evaluate/build it.
---
 pkgs/by-name/li/libdatrie/package.nix | 30 +++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdatrie/package.nix b/pkgs/by-name/li/libdatrie/package.nix
index 4403f1cf1cca..a0a59d7cf549 100644
--- a/pkgs/by-name/li/libdatrie/package.nix
+++ b/pkgs/by-name/li/libdatrie/package.nix
@@ -44,15 +44,37 @@ stdenv.mkDerivation rec {
       sed -i "5iAC_INIT(${pname},${version},[${reports}])" configure.ac
     '';
 
-  postInstall = ''
-    installManPage man/trietool.1
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isMinGW ''
+      # Upstream's install hook creates `trietool-0.2 -> trietool`, but on MinGW
+      # the executable is `trietool.exe`, leaving a dangling symlink that fails
+      # Nix's noBrokenSymlinks fixup.
+      #
+      # Mirror MSYS2 behavior: provide a versioned `.exe` and ensure the
+      # unversioned name exists as a shim.
+      if [ -L "$bin/bin/trietool-0.2" ]; then
+        rm -f "$bin/bin/trietool-0.2"
+      fi
+
+      if [ -e "$bin/bin/trietool.exe" ]; then
+        cp -f "$bin/bin/trietool.exe" "$bin/bin/trietool-0.2.exe"
+
+        if [ ! -e "$bin/bin/trietool" ]; then
+          ln -s trietool.exe "$bin/bin/trietool"
+        fi
+
+        ln -s trietool-0.2.exe "$bin/bin/trietool-0.2"
+      fi
+    ''
+    + ''
+      installManPage man/trietool.1
+    '';
 
   meta = {
     homepage = "https://linux.thai.net/~thep/datrie/datrie.html";
     description = "This is an implementation of double-array structure for representing trie";
     license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = [ ];
     pkgConfigModules = [ "datrie-0.2" ];
   };
