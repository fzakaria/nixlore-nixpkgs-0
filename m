From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] eureka-ideas: drop
Date: Sat, 07 Feb 2026 12:36:09 +0000
Message-ID: <487943.patch.333cae62d9fa@nixpkgs.nixlore.dev>
In-Reply-To: <487943@nixpkgs.nixlore.dev>
References: <487943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487943/commits/333cae62d9fa3395ef1447a554b7364b9834952d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eureka-ideas/package.nix | 43 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/eu/eureka-ideas/package.nix

diff --git a/pkgs/by-name/eu/eureka-ideas/package.nix b/pkgs/by-name/eu/eureka-ideas/package.nix
deleted file mode 100644
index 204d71d86a64..000000000000
--- a/pkgs/by-name/eu/eureka-ideas/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  libgit2,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "eureka-ideas";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "simeg";
-    repo = "eureka";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-NJ1O8+NBG0y39bMOZeah2jSZlvnPrtpCtXrgAYmVrAc=";
-  };
-
-  cargoHash = "sha256-nTYMKJ5OCApqooIF1dsDLriPfYjkZkTdtzpkJya/5ag=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libgit2
-    openssl
-  ];
-
-  useNextest = true;
-
-  meta = {
-    description = "CLI tool to input and store your ideas without leaving the terminal";
-    homepage = "https://github.com/simeg/eureka";
-    changelog = "https://github.com/simeg/eureka/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "eureka";
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ef76fea57b25..46f7961c4823 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -651,6 +651,7 @@ mapAliases {
   etBook = warnAlias "'etBook' has been renamed to 'et-book'" et-book; # Added 2026-02-08
   ethercalc = throw "'ethercalc' has been removed from nixpkgs as the project was old, unmaintained, and could not be packaged well in nixpkgs"; # Added 2025-11-28
   ethersync = warnAlias "'ethersync' has been renamed to 'teamtype'" teamtype; # Added 2025-10-31
+  eureka-ideas = throw "'eureka-ideas' has been removed as it has been unmaintained upstream since April 2023"; # Added 2026-02-07
   evolve-core = throw "'evolve-core' has been removed, as it hindered the removal of flutter329"; # Added 2026-01-25
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
