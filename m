From: =?utf-8?q?Zafer_Oru=C3=A7o=C4=9Flu?= <172007734+ZaferOrucoglu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tuxedo-drivers: install hwdb and modprobe rules
Date: Thu, 05 Nov 2026 12:01:16 +0000
Message-ID: <583595.patch.2d0ff251f5e0@nixpkgs.nixlore.dev>
In-Reply-To: <583595@nixpkgs.nixlore.dev>
References: <583595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583595/commits/2d0ff251f5e0fb20a2840bdb1c94e6698c827c33
X-GitHub-Login: ZaferOrucoglu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index bd643d9f1c9a..a2c489e58d45 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm0644 \
       -t "$out/etc/udev/rules.d" \
       files/usr/lib/udev/rules.d/*
+      install -Dm 0644 -t $out/etc/udev/hwdb.d files/usr/lib/udev/hwdb.d/*
+      install -Dm 0644 -t $out/etc/modprobe.d files/usr/lib/modprobe.d/*
   '';
 
   buildInputs = [ pahole ];
