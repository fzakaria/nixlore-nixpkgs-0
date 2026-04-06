From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-user-chroot: init at 2.1.1
Date: Mon, 06 Apr 2026 13:23:43 +0000
Message-ID: <507269.patch.598e6fb72900@nixpkgs.nixlore.dev>
In-Reply-To: <507269@nixpkgs.nixlore.dev>
References: <507269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507269/commits/598e6fb7290092de0c128a05d69c66bc01153f0d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 034e700013fa793eda3c52c591b0d9f46d0b48e6)
---
 pkgs/by-name/ni/nix-user-chroot/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-user-chroot/package.nix

diff --git a/pkgs/by-name/ni/nix-user-chroot/package.nix b/pkgs/by-name/ni/nix-user-chroot/package.nix
new file mode 100644
index 000000000000..2c14c1d74971
--- /dev/null
+++ b/pkgs/by-name/ni/nix-user-chroot/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkgsStatic,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-user-chroot";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nix-user-chroot";
+    tag = finalAttrs.version;
+    hash = "sha256-PU71ulCYaT7vM70ariJAgOXBqfBzWDsMh+l4tcnbGYw=";
+  };
+
+  cargoHash = "sha256-VgwLuR+ZGIZi2aTBAevngTyZLswduFbKzoFgL9TFUj4=";
+
+  passthru.updateScript = nix-update-script { };
+
+  NIX_USER_CHROOT_TEST_BUSYBOX = "${pkgsStatic.busybox}/bin/busybox";
+  checkFlags = [
+    "--skip=run_nix_install" # Test requires network
+  ];
+
+  meta = {
+    description = "Install & Run Nix Programs without root permissions";
+    homepage = "https://github.com/nix-community/nix-user-chroot";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      eveeifyeve
+      mic92
+    ];
+    mainProgram = "nix-user-chroot";
+  };
+})
