From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] avahi: add withLibevent
Date: Tue, 29 Sep 2026 03:07:42 +0000
Message-ID: <568093.patch.e7262951336a@nixpkgs.nixlore.dev>
In-Reply-To: <568093@nixpkgs.nixlore.dev>
References: <568093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568093/commits/e7262951336acbaa6f1591b7fb65c495b45c2c70
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30c292e75e59bf964e2c281c7c97f8250ab38e0a)
---
 pkgs/by-name/av/avahi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index f64aff25f347..fbe367eaa577 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -15,6 +15,7 @@
   autoreconfHook,
   libiconv,
   libevent,
+  libeventSupport ? true,
   nixosTests,
   gtk3Support ? false,
   glibSupport ? true,
@@ -210,7 +211,6 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     expat
     libiconv
-    libevent
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     libpcap
@@ -218,6 +218,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals gtk3Support [
     gtk3
   ]
+  ++ lib.optionals libeventSupport [
+    libevent
+  ]
   ++ lib.optionals qt5Support [
     qt5
   ]
