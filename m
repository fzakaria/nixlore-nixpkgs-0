From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sequoia-sop: rename from sequoia-sqop
Date: Thu, 22 Jan 2026 00:54:26 +0000
Message-ID: <482495.patch.37d2e8be4f84@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495/commits/37d2e8be4f84fb3b7c66face08759d26ed39b249
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this package was first created in
85c4c223572a50ebecdbb8dbe01e27c9afecd89d, the homepage of the project
ended with `sqop`. Since the mainProgram of it is and was `sqop`, it
made sense to use the `sqop` suffix in the `pname` and attribute.
Nowadays, that homepage is 404, and by comparing:

- https://repology.org/project/sequoia-sqop/versions
- https://repology.org/project/sequoia-sop/versions

We see the latter is the more abundant, hence the rename. The alias is
not a warning in order to express the fact it is still legitimate to
address this project as sqop - named after the command line main
program.
---
 pkgs/by-name/se/sequoia-sop/package.nix  | 62 +++++++++++++++++++++++
 pkgs/by-name/se/sequoia-sqop/package.nix | 64 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/se/sequoia-sop/package.nix
 delete mode 100644 pkgs/by-name/se/sequoia-sqop/package.nix

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
new file mode 100644
index 000000000000..976c2334d062
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitLab,
+  nettle,
+  nix-update-script,
+  installShellFiles,
+  rustPlatform,
+  sqlite,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sequoia-sop";
+  version = "0.37.3";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-sop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7fyItwtzNia97fbLJ1YkpkS7KmCo3I81uksh3lNvxwU=";
+  };
+
+  cargoHash = "sha256-NrJYFf2bK/QwfFpIrPD8Zc9N/tKVbN2I48jA2B0rNWk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    installShellFiles
+  ];
+
+  buildInputs = [
+    nettle
+    sqlite
+  ];
+
+  buildFeatures = [ "cli" ];
+
+  env.ASSET_OUT_DIR = "/tmp/";
+
+  # Install manual pages
+  postInstall = ''
+    installManPage /tmp/man-pages/*.*
+    installShellCompletion --cmd sqop \
+      --bash /tmp/shell-completions/sqop.bash \
+      --fish /tmp/shell-completions/sqop.fish \
+      --zsh /tmp/shell-completions/_sqop
+    # Also elv and powershell are generated there
+  '';
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/v${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "sqop";
+  };
+})
diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
deleted file mode 100644
index da1c71fe3be9..000000000000
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  nettle,
-  nix-update-script,
-  installShellFiles,
-  rustPlatform,
-  sqlite,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "sequoia-sqop";
-  version = "0.37.3";
-
-  src = fetchFromGitLab {
-    owner = "sequoia-pgp";
-    # From some reason the repository is not sequoia-sqop - like the command
-    # generated etc
-    repo = "sequoia-sop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7fyItwtzNia97fbLJ1YkpkS7KmCo3I81uksh3lNvxwU=";
-  };
-
-  cargoHash = "sha256-NrJYFf2bK/QwfFpIrPD8Zc9N/tKVbN2I48jA2B0rNWk=";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-    installShellFiles
-  ];
-
-  buildInputs = [
-    nettle
-    sqlite
-  ];
-
-  buildFeatures = [ "cli" ];
-
-  env.ASSET_OUT_DIR = "/tmp/";
-
-  # Install manual pages
-  postInstall = ''
-    installManPage /tmp/man-pages/*.*
-    installShellCompletion --cmd sqop \
-      --bash /tmp/shell-completions/sqop.bash \
-      --fish /tmp/shell-completions/sqop.fish \
-      --zsh /tmp/shell-completions/_sqop
-    # Also elv and powershell are generated there
-  '';
-
-  doCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
-    homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";
-    changelog = "https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/v${finalAttrs.src.tag}/NEWS";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    mainProgram = "sqop";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 479af8a8f89e..17f75a3bbad7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1532,6 +1532,7 @@ mapAliases {
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
+  sequoia-sqop = sequoia-sop; # Added 2026-01-23
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
