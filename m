From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libfido2: remove udevCheckHook
Date: Sat, 14 Nov 2026 18:16:20 +0000
Message-ID: <588294.patch.63be310757ab@nixpkgs.nixlore.dev>
In-Reply-To: <588294@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294/commits/63be310757ab24b4fca8c7180644efd627712eee
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevCheckHook depends on systemdMinimal and thus introduces the need for
a third intermediate systemd build. Remove it, to make it easier to
build systemd.
---
 pkgs/by-name/li/libfido2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index 2dfceee0d167..e916ed518b2f 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -8,7 +8,8 @@
   libcbor,
   openssl,
   udev,
-  udevCheckHook,
+  # This package should not depend on udevCheckHook as it's in the systemd
+  # closure and would introduce another systemd build.
   zlib,
   withPcsclite ? true,
   pcsclite,
@@ -27,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    udevCheckHook
   ];
 
   buildInputs = [
