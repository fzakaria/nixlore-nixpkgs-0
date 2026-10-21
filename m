From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeberg-cli: drop
Date: Wed, 21 Oct 2026 20:42:19 +0000
Message-ID: <576997.patch.df60cafe9caa@nixpkgs.nixlore.dev>
In-Reply-To: <576997@nixpkgs.nixlore.dev>
References: <576997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576997/commits/df60cafe9caacef2be2ddad83fcf76625826445d
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeberg-cli/package.nix | 55 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/co/codeberg-cli/package.nix

diff --git a/pkgs/by-name/co/codeberg-cli/package.nix b/pkgs/by-name/co/codeberg-cli/package.nix
deleted file mode 100644
index 355dd067ea1a..000000000000
--- a/pkgs/by-name/co/codeberg-cli/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  fetchFromCodeberg,
-  installShellFiles,
-  lib,
-  libgit2,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  versionCheckHook,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "codeberg-cli";
-  version = "0.5.5";
-
-  __structuredAttrs = true;
-
-  src = fetchFromCodeberg {
-    owner = "Aviac";
-    repo = "codeberg-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yjWAL4Tu9nuQsy8fDhga5lsxYwooE0fW70zfp7Dqq3Y=";
-  };
-
-  env.LIBGIT2_NO_VENDOR = 1;
-
-  cargoHash = "sha256-AD4VLGsxkfl1UwJmZhR183Gk7ltjEyH9tlt+iKNs5J0=";
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-
-  buildInputs = [
-    libgit2
-    openssl
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd berg \
-      --bash <($out/bin/berg completion bash) \
-      --fish <($out/bin/berg completion fish) \
-      --zsh <($out/bin/berg completion zsh)
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "CLI Tool for Codeberg similar to gh and glab";
-    homepage = "https://codeberg.org/Aviac/codeberg-cli";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ robwalt ];
-    mainProgram = "berg";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 68b15a6581dd..26434f31dba5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -604,6 +604,7 @@ mapAliases {
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
+  codeberg-cli = throw "'codeberg-cli' has been removed, as it archived upstream. Consider using `forgejo-cli` instead."; # Added 2026-10-21
   codeberg-pages = throw "'codeberg-pages' has been removed as upstream ceased development and is unmaintained"; # Added 2026-10-22
   CoinMP = throw "'CoinMP' has been renamed to/replaced by 'coinmp'"; # Converted to throw 2025-10-27
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Added 2025-08-08
