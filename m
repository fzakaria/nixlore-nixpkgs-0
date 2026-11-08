From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libusb1: enable strictDeps
Date: Sun, 08 Nov 2026 13:53:24 +0000
Message-ID: <584953.patch.71fb4ba5512c@nixpkgs.nixlore.dev>
In-Reply-To: <584953@nixpkgs.nixlore.dev>
References: <584953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584953/commits/71fb4ba5512cacee5cf4f895eda1beee76814419
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusb1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libusb1/package.nix b/pkgs/by-name/li/libusb1/package.nix
index 06f18ee6e5ca..2e2c99861478 100644
--- a/pkgs/by-name/li/libusb1/package.nix
+++ b/pkgs/by-name/li/libusb1/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Checking these by propagated hook might improve discoverability
   propagatedNativeBuildInputs = lib.optional enableUdev udevCheckHook;
 
+  strictDeps = true;
+
   dontDisableStatic = withStatic;
 
   # libusb-1.0.rc:11: fatal error: opening dependency file .deps/libusb-1.0.Tpo: No such file or directory
