From: "Zorgosto" <34967740+Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-drivers: fix udev rules folder location
Date: Thu, 05 Nov 2026 10:31:45 +0000
Message-ID: <583561.patch.b81561125d56@nixpkgs.nixlore.dev>
In-Reply-To: <583561@nixpkgs.nixlore.dev>
References: <583561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583561/commits/b81561125d564e18d7ac7b4b21923cc7459c9f5b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fb07318fb5ea0690eaeec4275b590c9e1c84139)
---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index d987319d0e22..fa2023b89599 100644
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
