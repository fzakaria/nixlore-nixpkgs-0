From: "Dan Habot" <dan.habot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ev-cmd: init at 1.0.1
Date: Wed, 04 Feb 2026 04:38:05 +0000
Message-ID: <486822.patch.acbbf73f52ab@nixpkgs.nixlore.dev>
In-Reply-To: <486822@nixpkgs.nixlore.dev>
References: <486822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486822/commits/acbbf73f52ab74a26e68c2b5be7de8366dfa1859
X-GitHub-Login: danhab99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/ev-cmd/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ev/ev-cmd/package.nix

diff --git a/pkgs/by-name/ev/ev-cmd/package.nix b/pkgs/by-name/ev/ev-cmd/package.nix
new file mode 100644
index 000000000000..0a4b9e2f5dac
--- /dev/null
+++ b/pkgs/by-name/ev/ev-cmd/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ev-cmd";
+  version = "1.0.1";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  src = fetchFromGitHub {
+    owner = "danhab99";
+    repo = "ev-cmd";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-zGawHgJx/KPbM8T5jKXAPOvhbNwzMa8acCgNaIyg1Fs=";
+  };
+
+  cargoHash = "sha256-YTVw1w+pr+G7c+1edKtul72n8q71R2+kheHIV/KTybg=";
+
+  meta = {
+    description = "Simple keyboard based command runner";
+    homepage = "https://github.com/danhab99/ev-cmd";
+    changelog = "https://github.com/danhab99/ev-cmd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danhab99 ];
+    mainProgram = "ev-cmd";
+  };
+})
