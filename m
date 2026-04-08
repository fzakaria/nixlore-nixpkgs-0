From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.ena: fix cross
Date: Wed, 08 Apr 2026 23:56:06 +0000
Message-ID: <508117.patch.cdc988c563c0@nixpkgs.nixlore.dev>
In-Reply-To: <508117@nixpkgs.nixlore.dev>
References: <508117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508117/commits/cdc988c563c0a9be4fa04740c4d5e284505e8548
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index be0718d9b5dd..8a4e9d687929 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
+  postPatch = ''
+    substituteInPlace kernel/linux/ena/configure.sh --replace-fail '^HOSTCC' '^CC'
+  '';
   configurePhase = ''
     runHook preConfigure
     cd kernel/linux/ena
