From: "ilyusha" <github@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] epson_201310w: keep the resource file name relative in the PPD
Date: Wed, 30 Sep 2026 17:08:25 +0000
Message-ID: <568735.patch.d2f0a20603ea@nixpkgs.nixlore.dev>
In-Reply-To: <568735@nixpkgs.nixlore.dev>
References: <568735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735/commits/d2f0a20603ea991b0ac9966eb968d5b09c7dbfd1
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The filter looks up *epcgResourceData relative to its own resource
directory, $out/resource, which it gets at build time. postFixup
rewrote the value to an absolute store path, so the filter opened

    $out/resource/$out/resource/Epson_201310w.1.data

did not find it, and exited with status 1 after it sent only the job
header. CUPS reports "Filter failed" for every job, and the printer
prints nothing.

The PPD from Epson carries the bare file name, and it works unchanged.
Only the watermark paths, which the filter reads as they are, need the
store path.

Assisted-by: Claude Code:claude-opus-5-5 (mostly)
---
 pkgs/by-name/ep/epson_201310w/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
index d7652d1fc582..0ca3df9c860b 100644
--- a/pkgs/by-name/ep/epson_201310w/package.nix
+++ b/pkgs/by-name/ep/epson_201310w/package.nix
@@ -45,8 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     substituteInPlace $out/share/cups/model/EPSON_L120.ppd \
-      --replace-fail "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark" \
-      --replace-fail "Epson_201310w.1.data" "$out/resource/Epson_201310w.1.data"
+      --replace-fail "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark"
   '';
 
   meta = {
