From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] zfs: enable strictDeps and structuredAttrs
Date: Thu, 05 Feb 2026 16:51:39 +0000
Message-ID: <487343.patch.e5b6db608b7d@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/e5b6db608b7ddf457af3d787450ba81d2ea45820
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index e2b064493a44..b6209b5e4f24 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -127,8 +127,9 @@ let
             })
           }/bin/exportfs"
           substituteInPlace ./lib/libshare/smb.h        --replace-fail "/usr/bin/net"            "/run/current-system/sw/bin/net"
-          # Disable dynamic loading of libcurl
-          substituteInPlace ./config/user-libfetch.m4   --replace-fail "curl-config --built-shared" "true"
+          # Disable dynamic loading of libcurl and run the host curl-config, which is not on PATH
+          substituteInPlace ./config/user-libfetch.m4   --replace-fail "curl-config --built-shared" "true" \
+                                                        --replace-fail "curl-config --" "${lib.getDev curl}/bin/curl-config --"
           substituteInPlace ./config/user-systemd.m4    --replace-fail "/usr/lib/modules-load.d" "$out/etc/modules-load.d"
           substituteInPlace ./config/zfs-build.m4       --replace-fail "\$sysconfdir/init.d"     "$out/etc/init.d" \
                                                         --replace-fail "/etc/default"            "$out/etc/default"
@@ -174,6 +175,9 @@ let
           grep --quiet '^Linux-Maximum: *${lib.escapeRegex kernelMaxSupportedMajorMinor}$' META
         '';
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       nativeBuildInputs = [
         autoreconfHook269
         nukeReferences
