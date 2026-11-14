From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: systemd -> systemdLibs
Date: Sat, 14 Nov 2026 11:30:14 +0000
Message-ID: <588091.patch.fd2fe5f35552@nixpkgs.nixlore.dev>
In-Reply-To: <588091@nixpkgs.nixlore.dev>
References: <588091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588091/commits/fd2fe5f355527b90cda9bcd50358be5f80559d76
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basically identical output (checked by diffoscope),
except for changed IA hash and changed relocation
adresses due to `systemd-minimal-libs` being more
bytes than just `systemd`.
---
 pkgs/by-name/va/valkey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 095f21988a91..5421fa6f6fb9 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -10,8 +10,8 @@
   ps,
   getconf,
   python3Packages,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   # dependency ordering is broken at the moment when building with openssl
   tlsSupport ? !stdenv.hostPlatform.isStatic,
   openssl,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     lib.optional useSystemJemalloc jemalloc
-    ++ lib.optional withSystemd systemd
+    ++ lib.optional withSystemd systemdLibs
     ++ lib.optional tlsSupport openssl;
 
   strictDeps = true;
