From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freenet-riverctl: init at 0.2.16
Date: Sat, 25 Jul 2026 16:37:57 +0000
Message-ID: <545671.patch.50c13f78d76e@nixpkgs.nixlore.dev>
In-Reply-To: <545671@nixpkgs.nixlore.dev>
References: <545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545671/commits/50c13f78d76e98385ece1ceba65333f5360c4e7d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenet-riverctl/package.nix | 54 ++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/fr/freenet-riverctl/package.nix

diff --git a/pkgs/by-name/fr/freenet-riverctl/package.nix b/pkgs/by-name/fr/freenet-riverctl/package.nix
new file mode 100644
index 000000000000..d1d9c35d6a8d
--- /dev/null
+++ b/pkgs/by-name/fr/freenet-riverctl/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  rustc,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "freenet-riverctl";
+  version = "0.2.16";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "freenet";
+    repo = "river";
+    tag = "riverctl-v${finalAttrs.version}";
+    hash = "sha256-ruDIbsIKEbfGIcxdwih/ye+sLHvxRFO9Ddghr40L0Qc=";
+  };
+
+  cargoHash = "sha256-oQwbnAkGifnzHyRes91ay/w/zcXmbTzNDfyx3dCYJCQ=";
+
+  # This integration test needs a sibling freenet-core workspace checkout
+  postPatch = ''
+    rm cli/tests/message_flow.rs
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  cargoBuildFlags = [ "--package=riverctl" ];
+  cargoTestFlags = [ "--package=riverctl" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=riverctl-v([\\d.]+)" ];
+  };
+
+  meta = {
+    description = "Command-line client for driving River rooms";
+    homepage = "https://freenet.org/river/";
+    donationPage = "https://freenet.org/donate/";
+    changelog = "https://github.com/freenet/river/releases/tag/riverctl-v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "riverctl";
+    inherit (rustc.meta) platforms;
+  };
+})
