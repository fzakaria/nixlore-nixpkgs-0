From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF-xen: init
Date: Sun, 17 May 2026 18:26:11 +0000
Message-ID: <521333.patch.24208fbf36e0@nixpkgs.nixlore.dev>
In-Reply-To: <521333@nixpkgs.nixlore.dev>
References: <521333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521333/commits/24208fbf36e081d9923756493ff58271566db223
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hongbo <hehongbo@mail.com>
---
 pkgs/by-name/ov/OVMF-xen/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/ov/OVMF-xen/package.nix

diff --git a/pkgs/by-name/ov/OVMF-xen/package.nix b/pkgs/by-name/ov/OVMF-xen/package.nix
new file mode 100644
index 000000000000..2b985e22c141
--- /dev/null
+++ b/pkgs/by-name/ov/OVMF-xen/package.nix
@@ -0,0 +1,17 @@
+{ lib, OVMF }:
+
+(OVMF.override {
+  projectDscPath = "OvmfPkg/OvmfXen.dsc";
+  fwPrefix = "OVMF";
+  metaPlatforms = builtins.filter (lib.hasPrefix "x86_64-") OVMF.meta.platforms;
+}).overrideAttrs
+  (oldAttrs: {
+    __structuredAttrs = true;
+
+    pname = "OVMF-xen";
+
+    meta = oldAttrs.meta // {
+      description = "Sample UEFI firmware for Xen guests";
+      teams = [ lib.teams.xen ];
+    };
+  })
