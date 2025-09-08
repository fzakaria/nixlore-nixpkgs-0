From: "Martin Woods" <weti.sobe@pen-net.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.tuxedo-drivers: added copy of udev rules
Date: Mon, 08 Sep 2025 08:30:28 +0000
Message-ID: <441147.patch.21d59c1293e2@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147/commits/21d59c1293e23dfd204661e52bd514b40e820014
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index deb5828b7c80..7220145adb61 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./no-cp-etc-usr.patch ];
 
+  postInstall = ''
+    echo "Running postInstallhook"
+    install -Dm 0644 -t $out/etc/udev/rules.d usr/lib/udev/rules.d/*
+  '';
+
   buildInputs = [ pahole ];
   nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
 
