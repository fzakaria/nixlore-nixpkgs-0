From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ropr: init at 0.2.26-unstable-2025-07-20
Date: Sat, 19 Jul 2025 02:07:36 +0000
Message-ID: <426551.patch.797e0cdfd1a9@nixpkgs.nixlore.dev>
In-Reply-To: <426551@nixpkgs.nixlore.dev>
References: <426551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426551/commits/797e0cdfd1a9c57b1867d653516c891cf86b9262
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ropr/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ro/ropr/package.nix

diff --git a/pkgs/by-name/ro/ropr/package.nix b/pkgs/by-name/ro/ropr/package.nix
new file mode 100644
index 000000000000..5fc76d4336ee
--- /dev/null
+++ b/pkgs/by-name/ro/ropr/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ropr";
+  version = "0.2.26-unstable-2025-07-20";
+
+  src = fetchFromGitHub {
+    owner = "Ben-Lichtman";
+    repo = "ropr";
+    rev = "ec3eb2d91d9b4a940a8013a079ead47d7eab6dac";
+    hash = "sha256-iN6CSivyBe6Ibbl+oQ2wThbSyHTKne14XsilkMntnfE=";
+  };
+
+  cargoHash = "sha256-4YEriANTAt1dx9bXhlHFN+kNLde+8BLocuhXdFG24xo=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  preVersionCheck = ''
+    version=${builtins.head (lib.splitString "-" finalAttrs.version)}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multithreaded ROP gadget finder for x86(_64)";
+    homepage = "https://github.com/Ben-Lichtman/ropr";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "ropr";
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+})
