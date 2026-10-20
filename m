From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: patch embedded ca bundle with cacert package
Date: Tue, 20 Oct 2026 23:09:27 +0000
Message-ID: <576589.patch.7932c4b70f46@nixpkgs.nixlore.dev>
In-Reply-To: <576589@nixpkgs.nixlore.dev>
References: <576589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576589/commits/7932c4b70f46c5dd66c0fdf050f941575088f51a
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a small script that is theoretically reusable for other PHP archives that replaces the archive entry with the contents of pkgs.cacert

Part of: #576541
Similar to: #576572
---
 pkgs/by-name/wp/wp-cli/package.nix |  9 ++++++++-
 pkgs/by-name/wp/wp-cli/patch.php   | 27 +++++++++++++++++++++++++++
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/wp/wp-cli/patch.php

diff --git a/pkgs/by-name/wp/wp-cli/package.nix b/pkgs/by-name/wp/wp-cli/package.nix
index a5858c44d159..3a6e98ab9d17 100644
--- a/pkgs/by-name/wp/wp-cli/package.nix
+++ b/pkgs/by-name/wp/wp-cli/package.nix
@@ -10,6 +10,7 @@
   writeScript,
   nix-update,
   common-updater-scripts,
+  cacert,
   phpIniFile ? null,
 }:
 
@@ -55,7 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 ${finalAttrs.src} $out/share/wp-cli/wp-cli.phar
+    cp --no-preserve=all ${finalAttrs.src} wp-cli.phar
+    ${lib.getExe php} -d phar.readonly=0 ${./patch.php} \
+      wp-cli.phar \
+      vendor/wp-cli/wp-cli/bundle/rmccue/requests/certificates/cacert.pem \
+      ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt
+
+    install -Dm444 wp-cli.phar       $out/share/wp-cli/wp-cli.phar
     install -Dm444 ${ini}            $out/etc/${ini.name}
     installShellCompletion --bash --name wp ${completion}
 
diff --git a/pkgs/by-name/wp/wp-cli/patch.php b/pkgs/by-name/wp/wp-cli/patch.php
new file mode 100644
index 000000000000..2e8c3dd19a37
--- /dev/null
+++ b/pkgs/by-name/wp/wp-cli/patch.php
@@ -0,0 +1,27 @@
+<?php
+
+# Usage: php -d phar.readonly=0 patch.php /path/to/input.phar <entry> /path/to/ca-bundle.crt
+
+$input = realpath($argv[1]);
+$entry = $argv[2];
+$replacement = realpath($argv[3]);
+
+echo "Patching PHAR archive:\n";
+echo "    Input: {$input}\n";
+echo "    Entry: {$entry}\n";
+echo "    Replacement: {$replacement}\n";
+
+$data = file_get_contents($replacement);
+
+if ($data === false || trim($data) === '') {
+    fwrite(STDERR, "cannot read ca bundle\n");
+    exit(1);
+}
+
+$phar = new Phar($input);
+if (!isset($phar[$entry])) {
+    throw new RuntimeException("cannot find entry {$entry} in phar");
+}
+$phar[$entry] = $data;
+
+echo "Patch finished\n";
