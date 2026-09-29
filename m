From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus: add capabilitySupport
Date: Tue, 29 Sep 2026 03:40:56 +0000
Message-ID: <568103.patch.c1969cba2f29@nixpkgs.nixlore.dev>
In-Reply-To: <568103@nixpkgs.nixlore.dev>
References: <568103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568103/commits/c1969cba2f29fcc6c3197255aa81bae73b8f5293
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1079af9538286c4622e873a4b4f5a47ab95b49e)
---
 pkgs/by-name/db/dbus/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index bd85379665e3..c739d36bb4ae 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -23,6 +23,7 @@
   libice,
   apparmorSupport ? stdenv.hostPlatform.isLinux,
   libauditSupport ? stdenv.hostPlatform.isLinux,
+  capabilitySupport ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -88,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
   ]
   ++ lib.optional enableSystemd systemdMinimal
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals capabilitySupport [
     libcap_ng
   ]
   ++ lib.optionals apparmorSupport [
