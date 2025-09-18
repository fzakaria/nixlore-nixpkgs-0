From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulletty: init at 0.1.7
Date: Thu, 18 Sep 2025 20:30:05 +0000
Message-ID: <444117.patch.a0ba392b048a@nixpkgs.nixlore.dev>
In-Reply-To: <444117@nixpkgs.nixlore.dev>
References: <444117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444117/commits/a0ba392b048a3b346c144c0a58d0e691ab9ee5e5
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulletty/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/bu/bulletty/package.nix

diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
new file mode 100644
index 000000000000..39148ecfece4
--- /dev/null
+++ b/pkgs/by-name/bu/bulletty/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bulletty";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "CrociDB";
+    repo = "bulletty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ceXHrsxUSDx4orlHTOdynYKDID/uvp8NxVMei1EqDA8=";
+  };
+
+  cargoHash = "sha256-vhZaklpNIGSMRSjD+WINphMVsAcepUJfw9WBnaxoK4c=";
+
+  # perl is required for bulletty package build for openssl
+  nativeBuildInputs = with pkgs; [
+    perl
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "bulletty is a feed reader for the terminal";
+    homepage = "https://bulletty.croci.dev/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FKouhai ];
+  };
+})
