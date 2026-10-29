From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdx: init at 0.7.0
Date: Thu, 29 Oct 2026 11:31:06 +0000
Message-ID: <580476.patch.2d521745164f@nixpkgs.nixlore.dev>
In-Reply-To: <580476@nixpkgs.nixlore.dev>
References: <580476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580476/commits/2d521745164f4e6a2a696ec143efa73a84e93e01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

APK and DEX decompiler

https://github.com/Ch0pin/rdx
---
 pkgs/by-name/rd/rdx/package.nix | 58 +++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/rd/rdx/package.nix

diff --git a/pkgs/by-name/rd/rdx/package.nix b/pkgs/by-name/rd/rdx/package.nix
new file mode 100644
index 000000000000..1d4cf4e769b5
--- /dev/null
+++ b/pkgs/by-name/rd/rdx/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rdx";
+  version = "0.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Ch0pin";
+    repo = "rdx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Eu3S4NtRPHczeDJYrAIoqYN0wIeB4JWjL6xqFfS/fZ0=";
+  };
+
+  cargoHash = "sha256-TNXmBvrnDUw78Sixv2lZBAlKHsOB9YOvk1YxNbpy6JU=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libxkbcommon
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
+
+  checkFlags = [
+    "--skip=native_java::cast_cleanup::tests::jvm_original_and_cleaned_preserve_values_and_overload_choice"
+    "--skip=transport::tests::noisy_stderr_is_drained_and_bounded"
+    "--skip=transport::tests::timeout_includes_blocked_stdin_and_closes_transport"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "APK and DEX decompiler";
+    homepage = "https://github.com/Ch0pin/rdx";
+    changelog = "https://github.com/Ch0pin/rdx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "rdx";
+  };
+})
