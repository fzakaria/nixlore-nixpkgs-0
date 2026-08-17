From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grav_2: init at 2.0.24
Date: Mon, 17 Aug 2026 17:22:15 +0000
Message-ID: <553677.patch.799bb93ac4ab@nixpkgs.nixlore.dev>
In-Reply-To: <553677@nixpkgs.nixlore.dev>
References: <553677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553677/commits/799bb93ac4ab9917714c964b2cb0ab4050ce3e46
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/01-nix.patch | 36 +++++++++++++++++++++++++
 pkgs/by-name/gr/grav_2/package.nix  | 42 +++++++++++++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/gr/grav_2/01-nix.patch
 create mode 100644 pkgs/by-name/gr/grav_2/package.nix

diff --git a/pkgs/by-name/gr/grav_2/01-nix.patch b/pkgs/by-name/gr/grav_2/01-nix.patch
new file mode 100644
index 000000000000..31d38e1ba3d4
--- /dev/null
+++ b/pkgs/by-name/gr/grav_2/01-nix.patch
@@ -0,0 +1,36 @@
+diff -Nurp grav-src/system/src/Grav/Common/Cache.php grav-src-nixos/system/src/Grav/Common/Cache.php
+--- grav-src/system/src/Grav/Common/Cache.php	1970-01-01 01:00:01.000000000 +0100
++++ grav-src-nixos/system/src/Grav/Common/Cache.php	2024-11-22 15:46:47.481175690 +0100
+@@ -517,7 +517,7 @@ class Cache extends Getters
+ 
+         $output[] = '';
+ 
+-        if (($remove === 'all' || $remove === 'standard') && file_exists($user_config)) {
++        if (($remove === 'all' || $remove === 'standard') && file_exists($user_config) && is_writable($user_config)) {
+             touch($user_config);
+ 
+             $output[] = '<red>Touched: </red>' . $user_config;
+@@ -544,7 +544,7 @@ class Cache extends Getters
+     {
+         $user_config = USER_DIR . 'config/system.yaml';
+ 
+-        if (file_exists($user_config)) {
++        if (file_exists($user_config) && is_writable($user_config)) {
+             touch($user_config);
+         }
+ 
+diff -Nurp grav-src/system/src/Grav/Console/Gpm/SelfupgradeCommand.php grav-src-nixos/system/src/Grav/Console/Gpm/SelfupgradeCommand.php
+--- grav-src/system/src/Grav/Console/Gpm/SelfupgradeCommand.php	1970-01-01 01:00:01.000000000 +0100
++++ grav-src-nixos/system/src/Grav/Console/Gpm/SelfupgradeCommand.php	2024-11-22 16:05:13.752536788 +0100
+@@ -94,6 +94,11 @@ class SelfupgradeCommand extends GpmComm
+         $input = $this->getInput();
+         $io = $this->getIO();
+ 
++        # Adopted from Arch package.
++        $io->error('Grav cannot be upgraded this way as it has been installed with a distribution package.');
++        $io->writeln('Use Nix to upgrade.');
++        return 1;
++
+         if (!class_exists(ZipArchive::class)) {
+             $io->title('GPM Self Upgrade');
+             $io->error('php-zip extension needs to be enabled!');
diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
new file mode 100644
index 000000000000..920031b1081d
--- /dev/null
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "grav";
+  version = "2.0.24";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src =
+    let
+      v = finalAttrs.version;
+    in
+    fetchzip {
+      url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
+      hash = "sha256-Plow++quy9/77wVr/Thz6QcFAn+rIJercbUdhKDe0Qs=";
+    };
+
+  patches = [
+    # Disables functionality that attempts to edit files in Nix store. Also adds
+    # a block of the self-upgrade command.
+    ./01-nix.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -R . $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast, simple, and flexible, file-based web platform";
+    homepage = "https://getgrav.com";
+    maintainers = with lib.maintainers; [ rycee ];
+    license = lib.licenses.mit;
+  };
+})
