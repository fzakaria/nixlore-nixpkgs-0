From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwin: init at 0.6.6
Date: Mon, 14 Jul 2025 21:02:05 +0000
Message-ID: <425205.patch.0fedde966c92@nixpkgs.nixlore.dev>
In-Reply-To: <425205@nixpkgs.nixlore.dev>
References: <425205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425205/commits/0fedde966c921527cea476c36962d6dab8847908
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwin/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/xw/xwin/package.nix

diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
new file mode 100644
index 000000000000..f7d206647c0d
--- /dev/null
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xwin";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "Jake-Shadle";
+    repo = "xwin";
+    tag = finalAttrs.version;
+    hash = "sha256-bow/TJ6aIXoNZDqCTlQYAMxEUiolby1axsKiLMk/jiA=";
+  };
+
+  cargoHash = "sha256-S/3EjlG0Dr/KKAYSFaX/aFh/CIc19Bv+rKYzKPWC+MI=";
+
+  doCheck = true;
+  # Requires network access
+  checkFlags = [
+    "--skip verify_compiles"
+    "--skip verify_deterministic"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = placeholder "out" + "/bin/xwin";
+
+  meta = {
+    description = "Utility for downloading the Microsoft CRT & Windows SDK libraries";
+    homepage = "https://github.com/Jake-Shadle/xwin";
+    changelog = "https://github.com/Jake-Shadle/xwin/releases/tag/" + finalAttrs.version;
+    mainProgram = "xwin";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ RossSmyth ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+  };
+})
