From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdtop: init at 0.2.6
Date: Tue, 28 Jul 2026 07:44:12 +0000
Message-ID: <546578.patch.94dc12712e7e@nixpkgs.nixlore.dev>
In-Reply-To: <546578@nixpkgs.nixlore.dev>
References: <546578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546578/commits/94dc12712e7e19741460036ec74f5ee94ab9d064
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lhl/amdtop

Assisted-by: nix-init
---
 pkgs/by-name/am/amdtop/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/am/amdtop/package.nix

diff --git a/pkgs/by-name/am/amdtop/package.nix b/pkgs/by-name/am/amdtop/package.nix
new file mode 100644
index 000000000000..8182df4eb87a
--- /dev/null
+++ b/pkgs/by-name/am/amdtop/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  libdrm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "amdtop";
+  version = "0.2.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lhl";
+    repo = "amdtop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B7/J7jZrJosNot6hnTJ568DxqG+ZRurBPoMDrO4diBk=";
+  };
+
+  cargoHash = "sha256-JXnZ9tYXZywcemN5fQRP8efyhnV+8WVxguk2JEugpj0=";
+
+  buildInputs = [
+    libdrm
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nvitop-style TUI frontend for amdgpu_top (AMDGPU + Strix Halo XDNA NPU";
+    homepage = "https://github.com/lhl/amdtop";
+    changelog = "https://github.com/lhl/amdtop/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pborzenkov ];
+    mainProgram = "amdtop";
+  };
+})
