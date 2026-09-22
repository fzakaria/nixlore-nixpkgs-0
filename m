From: "Yannik Tausch" <dev@ytausch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapitester: only build with udev on Linux
Date: Tue, 22 Sep 2026 18:47:33 +0000
Message-ID: <565973.patch.afcb835e6d8e@nixpkgs.nixlore.dev>
In-Reply-To: <565973@nixpkgs.nixlore.dev>
References: <565973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565973/commits/afcb835e6d8e5977d70debf6e930175cd2175393
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev resolves to Linux-only libudev-zero and is not needed on darwin; darwin builds of hidapitester use the IOKit backend instead.
---
 pkgs/by-name/hi/hidapitester/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
index 80f5dcc6452d..da8a58e7520a 100644
--- a/pkgs/by-name/hi/hidapitester/package.nix
+++ b/pkgs/by-name/hi/hidapitester/package.nix
@@ -28,8 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
   env.HIDAPITESTER_VERSION = finalAttrs.version;
 
   buildInputs = [
-    udev
     hidapi
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
   ];
 
   nativeBuildInputs = [
