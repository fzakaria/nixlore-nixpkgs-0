From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] util-linux: replace hardcoded path to `/usr/bin/mv`
Date: Thu, 11 Sep 2025 16:38:13 +0000
Message-ID: <442086.patch.f4628de3d44a@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/f4628de3d44ad3a8812c5a19f002197274fff57e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See TODO in https://github.com/NixOS/nixpkgs/pull/432567 for context

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/by-name/ut/util-linux/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 09e00a041605..70303a99050e 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -29,6 +29,7 @@
   installShellFiles,
   writeSupport ? stdenv.hostPlatform.isLinux,
   shadowSupport ? stdenv.hostPlatform.isLinux,
+  coreutils,
   # Doesn't build on Darwin, only makes sense on systems which have pam
   withLastlog ? !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform pam,
   gitUpdater,
@@ -190,17 +191,18 @@ stdenv.mkDerivation (finalAttrs: {
     prefix=$swap _moveSbin
     ln -svf "$swap/bin/"* $bin/bin/
   ''
-  # moveToOutput "lib/liblastlog2*" "$lastlog"
   + lib.optionalString withLastlog ''
     ${lib.optionalString (!stdenv.hostPlatform.isStatic) ''moveToOutput "lib/security" "$lastlog"''}
     moveToOutput "lib/tmpfiles.d/lastlog2-tmpfiles.conf" "$lastlog"
 
     moveToOutput "bin/lastlog2" "$lastlog"
     ln -svf "$lastlog/bin/"* $bin/bin/
+
   ''
   + lib.optionalString (withLastlog && systemdSupport) ''
     moveToOutput "lib/systemd/system/lastlog2-import.service" "$lastlog"
     substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
+      --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}" \
       --replace-fail "$bin/bin/lastlog2" "$lastlog/bin/lastlog2"
   '';
 
