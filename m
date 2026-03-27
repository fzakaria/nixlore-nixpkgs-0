From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-user-chroot: init at 2.1.1
Date: Fri, 27 Mar 2026 09:04:05 +0000
Message-ID: <503995.patch.034e700013fa@nixpkgs.nixlore.dev>
In-Reply-To: <503995@nixpkgs.nixlore.dev>
References: <503995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503995/commits/034e700013fa793eda3c52c591b0d9f46d0b48e6
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
