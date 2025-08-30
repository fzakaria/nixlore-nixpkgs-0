From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] usbmuxd2: enable `doPostInstall` for libusb1 packages that expose udev rules
Date: Sat, 30 Aug 2025 14:56:23 +0000
Message-ID: <438637.patch.f89aa24adc8f@nixpkgs.nixlore.dev>
In-Reply-To: <438637@nixpkgs.nixlore.dev>
References: <438637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438637/commits/f89aa24adc8f8e8f6525871db1a4af9e1c90a013
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libusb1` propagates the `udevCheckHook`.
Packages which depend on `libusb1` and expose udev
rules should enable the `doPostInstall` flag.

(cherry picked from commit 65012b363e86df989f2986700c52c45a90c205c7)
---
 pkgs/by-name/us/usbmuxd2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/us/usbmuxd2/package.nix b/pkgs/by-name/us/usbmuxd2/package.nix
index 788b54b58f7e..8bf55a74bfcd 100644
--- a/pkgs/by-name/us/usbmuxd2/package.nix
+++ b/pkgs/by-name/us/usbmuxd2/package.nix
@@ -72,6 +72,8 @@ clangStdenv.mkDerivation rec {
     libusb1
   ];
 
+  doInstallCheck = true;
+
   configureFlags = [
     "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
