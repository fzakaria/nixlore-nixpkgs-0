From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verusfmt: init at 0.7.4
Date: Thu, 03 Dec 2026 00:34:26 +0000
Message-ID: <596865.patch.0c234c77ae26@nixpkgs.nixlore.dev>
In-Reply-To: <596865@nixpkgs.nixlore.dev>
References: <596865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596865/commits/0c234c77ae26c344b38142b70713aaeec48847f4
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verusfmt/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ve/verusfmt/package.nix

diff --git a/pkgs/by-name/ve/verusfmt/package.nix b/pkgs/by-name/ve/verusfmt/package.nix
new file mode 100644
index 000000000000..b130cd2ff413
--- /dev/null
+++ b/pkgs/by-name/ve/verusfmt/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  rustfmt,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "verusfmt";
+  version = "0.7.4";
+
+  src = fetchFromGitHub {
+    owner = "verus-lang";
+    repo = "verusfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zaw90tm6R8hhcwLGyotNmoW86ZHQPmn/iqJvHqxXCbM=";
+  };
+
+  cargoHash = "sha256-uZwL5DTdcvpNkuTDh3YJY9/SPWm5yDRi/5qBldhd6ro=";
+
+  # Disable the self-updater ('axoupdater' feature)
+  buildNoDefaultFeatures = true;
+
+  nativeCheckInputs = [
+    rustfmt
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Opinionated formatter for Verus";
+    homepage = "https://github.com/verus-lang/verusfmt";
+    license = lib.licenses.mit;
+    mainProgram = "verusfmt";
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
