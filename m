From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: add locale to nativeCheckInputs on darwin and cross
Date: Thu, 19 Nov 2026 22:56:32 +0000
Message-ID: <590650.patch.fc57618e8f46@nixpkgs.nixlore.dev>
In-Reply-To: <590650@nixpkgs.nixlore.dev>
References: <590650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590650/commits/fc57618e8f46852d1870df6b57127bd8fde2ccc7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 6cadb8c94412..a4c2d36d763e 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -11,6 +11,7 @@
   libidn2,
   zlib,
   popt,
+  unixtools,
 
   config,
 
@@ -104,6 +105,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     python3
+  ]
+  # output-control-chars_test.py runs `locale -a`, which is missing from PATH
+  # on Darwin and when cross-compiling (e.g. pkgsStatic).
+  # TODO: add unconditionally; kept conditional to avoid rebuilds on Linux.
+  ++ lib.optionals (stdenv.buildPlatform.isDarwin || stdenv.buildPlatform != stdenv.hostPlatform) [
+    unixtools.locale
   ];
 
   # These require set-id, chown, xattrs, or unrestricted /proc/self/fd,
