From: "Zorgosto" <34967740+Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-drivers: fix udev rules folder location
Date: Fri, 23 Oct 2026 16:53:58 +0000
Message-ID: <577948.patch.3fb07318fb5e@nixpkgs.nixlore.dev>
In-Reply-To: <577948@nixpkgs.nixlore.dev>
References: <577948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577948/commits/3fb07318fb5ea0690eaeec4275b590c9e1c84139
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 36a939f04c94..bd643d9f1c9a 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -13,24 +13,26 @@
 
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
 
   postInstall = ''
-    echo "Running postInstallhook"
-    substituteInPlace usr/lib/udev/rules.d/* \
+    substituteInPlace files/usr/lib/udev/rules.d/* \
       --replace-quiet "/bin/bash" "${lib.getExe bash}" \
       --replace-quiet "/bin/sh" "${lib.getExe bash}"
-    install -Dm 0644 -t $out/etc/udev/rules.d usr/lib/udev/rules.d/*
+
+    install -Dm0644 \
+      -t "$out/etc/udev/rules.d" \
+      files/usr/lib/udev/rules.d/*
   '';
 
   buildInputs = [ pahole ];
