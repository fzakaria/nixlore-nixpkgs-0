From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn: use `--with-resolvconf`
Date: Thu, 05 Nov 2026 17:39:54 +0000
Message-ID: <583698.patch.fa5d040a0ff0@nixpkgs.nixlore.dev>
In-Reply-To: <583698@nixpkgs.nixlore.dev>
References: <583698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583698/commits/fa5d040a0ff05c30d3c89e4a1f3e8dbc85bdf3e8
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfortivpn/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 89317cd67520..947eb890d50c 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   ppp,
+  systemd,
   systemdLibs,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withPpp ? stdenv.hostPlatform.isLinux,
@@ -44,7 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--sysconfdir=/etc"
   ]
-  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+  ++ lib.optionals withSystemd [
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "--with-resolvconf=${systemd}/bin/resolvconf"
+  ]
   ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd"
   # configure: error: cannot check for file existence when cross compiling
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-proc";
