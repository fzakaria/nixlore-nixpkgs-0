From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] done: drop
Date: Sat, 07 Feb 2026 12:36:06 +0000
Message-ID: <487943.patch.b952a39b0751@nixpkgs.nixlore.dev>
In-Reply-To: <487943@nixpkgs.nixlore.dev>
References: <487943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487943/commits/b952a39b0751c9bb5c53633b2e78f8d308874ab6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/done/package.nix | 70 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/do/done/package.nix

diff --git a/pkgs/by-name/do/done/package.nix b/pkgs/by-name/do/done/package.nix
deleted file mode 100644
index 12607d4e80b0..000000000000
--- a/pkgs/by-name/do/done/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cargo,
-  glib,
-  meson,
-  ninja,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook4,
-  gdk-pixbuf,
-  gtk4,
-  libadwaita,
-  libsecret,
-  openssl,
-  sqlite,
-  gettext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "done";
-  version = "0.2.2";
-
-  src = fetchFromGitHub {
-    owner = "done-devs";
-    repo = "done";
-    rev = "v${version}";
-    hash = "sha256-SbeP7PnJd7jjdXa9uDIAlMAJLOrYHqNP5p9gQclb6RU=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-yEpaQa9hKOq0k9MurihbFM4tDB//TPCJdOgKA9tyqVc=";
-  };
-
-  nativeBuildInputs = [
-    cargo
-    glib
-    meson
-    ninja
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustc
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk4
-    libadwaita
-    libsecret
-    openssl
-    sqlite
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    GETTEXT_DIR = gettext;
-  };
-
-  meta = {
-    description = "Ultimate task management solution for seamless organization and efficiency";
-    homepage = "https://done.edfloreshz.dev/";
-    changelog = "https://github.com/done-devs/done/blob/${src.rev}/CHANGES.md";
-    license = lib.licenses.mpl20;
-    mainProgram = "done";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ce4a6270ed4..3c2081a49b5b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -597,6 +597,7 @@ mapAliases {
   docui = throw "'docui' has removed as it was deprecated and archived upstream. Consider using lazydocker instead"; # Added 2026-01-16
   dogdns = throw "'dogdns' has been removed as it is unmaintained upstream and vendors insecure dependencies. Consider switching to 'doggo', a similar tool."; # Added 2025-12-31
   dolphin-emu-beta = throw "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2025-10-27
+  done = throw "'done' has been removed as it was marked discontinued upstream since April 2024"; # Added 2026-02-07
   dontRecurseIntoAttrs = warnAlias "dontRecurseIntoAttrs has been removed from pkgs, use `lib.dontRecurseIntoAttrs` instead" lib.dontRecurseIntoAttrs; # Added 2025-10-30
   dotnetenv = throw "'dotnetenv' has been removed because it was unmaintained in Nixpkgs"; # Added 2025-07-11
   dotnetfx35 = throw "'dotnetfx35' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
