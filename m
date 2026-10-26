From: "Logan Rawlins" <maveric@gotskill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-laptop-kmod: install module certificate during module installation
Date: Mon, 26 Oct 2026 18:19:40 +0000
Message-ID: <579326.patch.466312cb06e9@nixpkgs.nixlore.dev>
In-Reply-To: <579326@nixpkgs.nixlore.dev>
References: <579326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579326/commits/466312cb06e91a2407e72d99683c0cfce930d720
X-GitHub-Login: mavericm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/framework-laptop-kmod/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
index 531b85a1e88d..a05dd5673972 100644
--- a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
+++ b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation {
     "DEPMOD=true"
   ];
 
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
   installTargets = [ "modules_install" ];
 
   passthru.updateScript = unstableGitUpdater { };
