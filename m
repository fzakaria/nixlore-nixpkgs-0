From: "Robbert Gurdeep Singh" <Robbert.GurdeepSingh@imec.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud34Packages.apps.memories: fix exiftool test
Date: Wed, 11 Nov 2026 13:39:18 +0000
Message-ID: <586723.patch.9b6e811d8a31@nixpkgs.nixlore.dev>
In-Reply-To: <586723@nixpkgs.nixlore.dev>
References: <586723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586723/commits/9b6e811d8a3189ce58faeabe5654306e8563e278
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the getExiftool() basically calling
["perl", "", "/nix/store/**/bin/exiftool", ...]
the extra ""caused the output to be wrong

Got wrong Exif data from test file 2004:08:31 19:52:58 <==> ======== /nix/store/7p1m7rvrgvgcnmr4qxw8a56vnflgdir7-nextcloud-app-memories-11.0.2/exiftest.jpg
2004:08:31 19:52:58
1 image files read
1 files could not be read
---
 .../packages/apps/memories-paths.diff         | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
index 12571d8557c2..06f428a5af35 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
+++ b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
@@ -31,3 +31,35 @@ index 7814f071..bb1309fa 100644
          // Check if the key is valid
          if (!\array_key_exists($key, self::DEFAULTS)) {
              throw new \InvalidArgumentException("Invalid system config key: {$key}");
+diff --git a/lib/Service/BinExt.php b/lib/Service/BinExt.php
+index 0b6a3fe..cea6450 100644
+--- a/lib/Service/BinExt.php
++++ b/lib/Service/BinExt.php
+@@ -136,18 +136,7 @@ final class BinExt
+      */
+     public function getExiftool(): array
+     {
+-        if (!$this->hasExiftoolEnv) {
+-            $this->hasExiftoolEnv = true;
+-            putenv('LANG=C'); // set perl lang to suppress warning
+-        }
+-
+-        $path = realpath(__DIR__.'/../../bin-ext/exiftool/exiftool') ?: '';
+-
+-        if ($this->systemConfig->get('memories.exiftool_no_local')) {
+-            return ['perl', $path];
+-        }
+-
+-        return [$this->getEPerlBin(), $path];
++        return ["@exiftool@"];
+     }
+
+     /**
+@@ -462,6 +451,7 @@ final class BinExt
+     public function testVipsBin(string $path): string
+     {
+         $version = trim(Util::execSafe([$path, '--version'], 3000) ?: '');
++        $version = preg_replace('/^vips-/', '', $version);
+         if (!preg_match('/^\d+\.\d+\.\d+(-\d+)?$/', $version)) {
+             throw new \Exception("failed to detect version, found {$version}");
+         }
