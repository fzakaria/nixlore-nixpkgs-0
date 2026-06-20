From: "Karui \"second2050\" Hoshimiya" <git@second2050.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel_fw: init at 0.1.2
Date: Sat, 20 Jun 2026 09:55:02 +0000
Message-ID: <533567.patch.086c0e89cdc3@nixpkgs.nixlore.dev>
In-Reply-To: <533567@nixpkgs.nixlore.dev>
References: <533567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533567/commits/086c0e89cdc30551f1056a10872050c386410c8d
X-GitHub-Login: second2050
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel_fw/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/in/intel_fw/package.nix

diff --git a/pkgs/by-name/in/intel_fw/package.nix b/pkgs/by-name/in/intel_fw/package.nix
new file mode 100644
index 000000000000..bc4b1230be6d
--- /dev/null
+++ b/pkgs/by-name/in/intel_fw/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "intel_fw";
+  version = "0.1.2";
+  src = fetchFromGitHub {
+    owner = "platform-system-interface";
+    repo = "intel_fw";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-eOJDbRwq4ilbRSmfKfZ95qyUvnPYZrwt+BhGCzij2R8=";
+  };
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-PLqvgG8qasbuE15EuiDlFaaU6Jm0UnODspCW1OZrE/I=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Modern Intel Firmware Tool and Library";
+    homepage = "https://platform-system-interface.github.io/intel_fw/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      karui
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "intel_fw";
+  };
+})
