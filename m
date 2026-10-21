From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typewriter: drop
Date: Wed, 21 Oct 2026 09:19:49 +0000
Message-ID: <576750.patch.0401c24e9d0c@nixpkgs.nixlore.dev>
In-Reply-To: <576750@nixpkgs.nixlore.dev>
References: <576750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576750/commits/0401c24e9d0c4486e4b9c8a1c78e2514557fc52d
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped maintaining typewriter and recommends using typesetter
instead.
---
 pkgs/by-name/ty/typewriter/package.nix | 68 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/ty/typewriter/package.nix

diff --git a/pkgs/by-name/ty/typewriter/package.nix b/pkgs/by-name/ty/typewriter/package.nix
deleted file mode 100644
index 706257a3a2e6..000000000000
--- a/pkgs/by-name/ty/typewriter/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  rustPlatform,
-  meson,
-  ninja,
-  pkg-config,
-  rustc,
-  cargo,
-  wrapGAppsHook4,
-  blueprint-compiler,
-  desktop-file-utils,
-  appstream-glib,
-  openssl,
-  libadwaita,
-  libpanel,
-  gtksourceview5,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "typewriter";
-  version = "0.1.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "JanGernert";
-    repo = "typewriter";
-    tag = "v.${finalAttrs.version}";
-    hash = "sha256-c4wh59RNYMyK1rwoxzjhDCtnGnAxGABAu5cugV3P0zU=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-YvzVpSAPORxjvbGQqRK1V8DKcF12NUOGOgmegJSODQc=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
-    wrapGAppsHook4
-    blueprint-compiler
-    desktop-file-utils
-    appstream-glib
-  ];
-
-  buildInputs = [
-    openssl
-    libadwaita
-    libpanel
-    gtksourceview5
-  ];
-
-  meta = {
-    mainProgram = "typewriter";
-    description = "Create documents with typst";
-    homepage = "https://gitlab.gnome.org/JanGernert/typewriter";
-    changelog = "https://gitlab.gnome.org/JanGernert/typewriter/-/releases/v.${finalAttrs.version}";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.da157 ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fcf98252f1f1..bd9e25582e7e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2683,6 +2683,7 @@ mapAliases {
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
   typescript-go = throw "'typescript-go' has been renamed to/replaced by 'typescript'"; # Added 2026-09-08
+  typewriter = throw "'typewriter' has been removed because upstream has stopped maintaining it, the developer recommends using 'typesetter'";
   typodermic-free-fonts = throw "'typodermic-free-fonts' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
   typodermic-public-domain = throw "'typodermic-public-domain' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
   typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
