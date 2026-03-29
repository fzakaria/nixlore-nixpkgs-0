From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] sic-image-cli: 0.22.4 -> imagineer 0.24.0
Date: Sun, 29 Mar 2026 13:04:05 +0000
Message-ID: <504682.patch.4fe26ef19f7b@nixpkgs.nixlore.dev>
In-Reply-To: <504682@nixpkgs.nixlore.dev>
References: <504682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504682/commits/4fe26ef19f7b589ce0195699815ea2717341aa95
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagineer/package.nix     | 57 +++++++++++++++++++++++
 pkgs/by-name/si/sic-image-cli/package.nix | 50 --------------------
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 58 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/im/imagineer/package.nix
 delete mode 100644 pkgs/by-name/si/sic-image-cli/package.nix

diff --git a/pkgs/by-name/im/imagineer/package.nix b/pkgs/by-name/im/imagineer/package.nix
new file mode 100644
index 000000000000..24e108b02ff0
--- /dev/null
+++ b/pkgs/by-name/im/imagineer/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nasm,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "imagineer";
+  version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "foresterre";
+    repo = "imagineer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pnnMRRccxSA5F6oIbe9wvdMmuSUMI7Da+NtwyH2psjo=";
+  };
+
+  cargoHash = "sha256-6QMMP6Uss9r6zNd/S6w7yo19IBOQyLmFvcn2o0MkOq4=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    nasm
+  ];
+
+  postBuild = ''
+    cargo run --example gen_completions
+  '';
+
+  postInstall = ''
+    installShellCompletion ig.{bash,fish}
+    installShellCompletion --zsh _ig
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Accessible image processing and conversion from the terminal";
+    homepage = "https://github.com/foresterre/sic";
+    changelog = "https://github.com/foresterre/sic/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+    mainProgram = "ig";
+    # The last successful Darwin Hydra build was in 2024
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
+  };
+})
diff --git a/pkgs/by-name/si/sic-image-cli/package.nix b/pkgs/by-name/si/sic-image-cli/package.nix
deleted file mode 100644
index a711e0468edc..000000000000
--- a/pkgs/by-name/si/sic-image-cli/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  nasm,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "sic-image-cli";
-  version = "0.22.4";
-
-  src = fetchFromGitHub {
-    owner = "foresterre";
-    repo = "sic";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-PFbHHO3m4mnV5s8DVev/iao9sC3FYht0whTHYzO25Yo=";
-  };
-
-  cargoHash = "sha256-HL/KCC8Y42OFL1LXoewmH1Bxp6FICuDjkTnK5DE94Ms=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    nasm
-  ];
-
-  postBuild = ''
-    cargo run --example gen_completions
-  '';
-
-  postInstall = ''
-    installShellCompletion sic.{bash,fish}
-    installShellCompletion --zsh _sic
-  '';
-
-  meta = {
-    description = "Accessible image processing and conversion from the terminal";
-    homepage = "https://github.com/foresterre/sic";
-    changelog = "https://github.com/foresterre/sic/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = [ ];
-    mainProgram = "sic";
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c19c4fc63eb1..e76e7bc92b58 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1778,6 +1778,7 @@ mapAliases {
   shades-of-gray-theme = throw "'shades-of-gray-theme' has been removed because upstream is a 404"; # Added 2025-12-20
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
+  sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
