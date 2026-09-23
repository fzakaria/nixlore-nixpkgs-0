From: "Agustin Mista" <agustin@mista.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtp-mount: init at 0.5.0
Date: Wed, 23 Sep 2026 17:52:26 +0000
Message-ID: <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
In-Reply-To: <566277@nixpkgs.nixlore.dev>
References: <566277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566277/commits/4be71bc08e0798da73425ed341cbef8c40e7e3e2
X-GitHub-Login: agustinmista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtp-mount/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtp-mount/package.nix

diff --git a/pkgs/by-name/mt/mtp-mount/package.nix b/pkgs/by-name/mt/mtp-mount/package.nix
new file mode 100644
index 000000000000..1d99c9c12f56
--- /dev/null
+++ b/pkgs/by-name/mt/mtp-mount/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fuse3,
+  testers,
+  mtp-mount,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mtp-mount";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "vdavid";
+    repo = "mtp-mount";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RxLFqonT+j1B9yyb7cQuoeFqtDAv26rqf5MI3x/v2iM=";
+  };
+
+  cargoHash = "sha256-4aUbMWeCbWoLJaqtANUjts0hXoe1HR85M0I75niHmqQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ fuse3 ];
+
+  checkFlags = [
+    # test_unregistering_a_virtual_device_does_not_disconnect_an_open_one fails in the sandbox
+    "--skip=test_unregistering_a_virtual_device_does_not_disconnect_an_open_one"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion { package = mtp-mount; };
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Mount MTP devices as local filesystems via FUSE";
+    homepage = "https://github.com/vdavid/mtp-mount";
+    changelog = "https://github.com/vdavid/mtp-mount/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      agustinmista
+    ];
+    mainProgram = "mtp-mount";
+    platforms = lib.platforms.linux;
+  };
+})
