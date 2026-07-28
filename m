From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uutils-login: drop
Date: Tue, 28 Jul 2026 11:29:02 +0000
Message-ID: <546635.patch.bdc94c044169@nixpkgs.nixlore.dev>
In-Reply-To: <546635@nixpkgs.nixlore.dev>
References: <546635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546635/commits/bdc94c0441690ec3bf83da30e785325156541b7f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-login/package.nix | 35 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/uu/uutils-login/package.nix

diff --git a/pkgs/by-name/uu/uutils-login/package.nix b/pkgs/by-name/uu/uutils-login/package.nix
deleted file mode 100644
index 2736ba70e553..000000000000
--- a/pkgs/by-name/uu/uutils-login/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "uutils-login";
-  version = "0-unstable-2026-04-23";
-
-  src = fetchFromGitHub {
-    owner = "uutils";
-    repo = "login";
-    rev = "2ac4e1518bd743f45b89e8db146d77feb14da197";
-    hash = "sha256-eQXEl4qWkn0X3EVL0Tj5VI2R092k7BKSyCJWClw1jxc=";
-  };
-
-  cargoHash = "sha256-zgKNU24HJFT/DISWflKNN9R88cioLxBNdL8eexCRAOE=";
-
-  cargoBuildFlags = [ "--workspace" ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = {
-    description = "Rust reimplemtation of the login project";
-    homepage = "https://github.com/uutils/login";
-    license = lib.licenses.mit;
-    mainProgram = "shadow";
-    maintainers = with lib.maintainers; [ kyehn ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6560bb5dfff5..617499ba8c28 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2699,6 +2699,7 @@ mapAliases {
   utillinux = warnAlias "'utillinux' has been renamed to/replaced by 'util-linux'" util-linux; # Converted to warning 2025-10-28
   utilmacros = util-macros; # Added 2025-02-04
   utsushi = throw "'utsushi' has been removed as it was archived upstream and depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
+  uutils-login = throw "'uutils-login' has been renamed to/replaced by 'uu-shadow'"; # Added 2026-08-08
   vaapiIntel = throw "'vaapiIntel' has been renamed to/replaced by 'intel-vaapi-driver'"; # Converted to throw 2025-10-27
   vaapiVdpau = throw "'vaapiVdpau' has been renamed to/replaced by 'libva-vdpau-driver'"; # Converted to throw 2025-10-27
   vacuum = throw "'vacuum' has been removed as upstream Vacuum-IM has been unmaintained since December 2021"; # Added 2026-04-26
