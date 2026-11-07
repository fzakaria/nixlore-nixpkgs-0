From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oo7-pam: fix reference to oo7-daemon-login
Date: Sat, 07 Nov 2026 01:11:56 +0000
Message-ID: <584231.patch.4434c5c1978d@nixpkgs.nixlore.dev>
In-Reply-To: <584231@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231/commits/4434c5c1978de9a46e4166d7579303bb30dc73b0
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oo7-pam uses the path $prefix/$libexecdir/oo7-daemon-login, so override
libexecdir to point to oo7-server where the binary lives.
---
 pkgs/by-name/oo/oo7-pam/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oo/oo7-pam/package.nix b/pkgs/by-name/oo/oo7-pam/package.nix
index d6479b8dd309..6d37db1e3310 100644
--- a/pkgs/by-name/oo/oo7-pam/package.nix
+++ b/pkgs/by-name/oo/oo7-pam/package.nix
@@ -3,6 +3,7 @@
   meson,
   ninja,
   oo7,
+  oo7-server,
   pam,
   pkg-config,
   rustPlatform,
@@ -35,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
   ];
 
+  # oo7-pam requires oo7-daemon-login, which is part of oo7-server
+  mesonFlags = [
+    "--libexecdir=${oo7-server}/libexec"
+  ];
+
   meta = {
     inherit (oo7.meta)
       homepage
