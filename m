From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbutils: enable strictDeps
Date: Sat, 31 Oct 2026 12:59:49 +0000
Message-ID: <581399.patch.307de60bacde@nixpkgs.nixlore.dev>
In-Reply-To: <581399@nixpkgs.nixlore.dev>
References: <581399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581399/commits/307de60bacde1644dc0127bf2f8ef50c402e1338
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbutils/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index dd790cdc00d2..ee58c21295cd 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -11,6 +11,7 @@
   libusb1,
   hwdata,
   python3,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,8 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libusb1
     python3
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive
   ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "man"
