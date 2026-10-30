From: =?utf-8?q?Zafer_Oru=C3=A7o=C4=9Flu?= <172007734+ZaferOrucoglu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Fri, 30 Oct 2026 04:55:59 +0000
Message-ID: <580808.patch.218f7aa6aa49@nixpkgs.nixlore.dev>
In-Reply-To: <580808@nixpkgs.nixlore.dev>
References: <580808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580808/commits/218f7aa6aa49296b1889cd6a7ce3e3ce56633b3a
X-GitHub-Login: ZaferOrucoglu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 36a939f04c94..1d498f167160 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -13,24 +13,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.20.1";
+  version = "4.25.0";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t+Y1qYFJ9EeYtMFtBIsHzG1J4IVunpZHevYsEZNHGH0=";
+    hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
   };
 
   patches = [ ./no-cp-usr.patch ];
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail '$(MAKEFLAGS)' ""
+  '';
 
   postInstall = ''
     echo "Running postInstallhook"
-    substituteInPlace usr/lib/udev/rules.d/* \
+    substituteInPlace files/usr/lib/udev/rules.d/* \
       --replace-quiet "/bin/bash" "${lib.getExe bash}" \
       --replace-quiet "/bin/sh" "${lib.getExe bash}"
-    install -Dm 0644 -t $out/etc/udev/rules.d usr/lib/udev/rules.d/*
+    install -Dm 0644 -t $out/etc/udev/rules.d files/usr/lib/udev/rules.d/*
+    install -Dm 0644 -t $out/etc/udev/hwdb.d files/usr/lib/udev/hwdb.d/*
+    install -Dm 0644 -t $out/etc/modprobe.d files/usr/lib/modprobe.d/*
   '';
 
   buildInputs = [ pahole ];
