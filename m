From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temper-usb: init at 1.0.0
Date: Sat, 05 Dec 2026 20:44:41 +0000
Message-ID: <598097.patch.fe1706d8b7ff@nixpkgs.nixlore.dev>
In-Reply-To: <598097@nixpkgs.nixlore.dev>
References: <598097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598097/commits/fe1706d8b7ff2552470c38d826dda9bb12f814a7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temper-usb/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/te/temper-usb/package.nix

diff --git a/pkgs/by-name/te/temper-usb/package.nix b/pkgs/by-name/te/temper-usb/package.nix
new file mode 100644
index 000000000000..e5d4a316cecc
--- /dev/null
+++ b/pkgs/by-name/te/temper-usb/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "temper-usb";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "drupol";
+    repo = "temper-usb";
+    tag = finalAttrs.version;
+    hash = "sha256-hJHP9qemu7qsAjjY8QRbq8u5bkSsk49AsTl9e9bOPW4=";
+  };
+
+  cargoHash = "sha256-W735PG0QRwMslmchns7kLXAVBgjZCMAt8rOqn7/1Lmo=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A command-line utility for reading temperature and humidity from USB TEMPer sensors on Linux";
+    homepage = "https://github.com/drupol/temper-usb";
+    changelog = "https://github.com/drupol/temper-usb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "temper-usb";
+  };
+})
