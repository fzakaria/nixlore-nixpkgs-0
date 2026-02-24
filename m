From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] next-ls: remove as archived upstream
Date: Tue, 24 Feb 2026 21:25:30 +0000
Message-ID: <493795.patch.8c11d3b95102@nixpkgs.nixlore.dev>
In-Reply-To: <493795@nixpkgs.nixlore.dev>
References: <493795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493795/commits/8c11d3b951028647145399d18faa8867f438e9ae
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/next-ls/package.nix | 46 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/ne/next-ls/package.nix

diff --git a/pkgs/by-name/ne/next-ls/package.nix b/pkgs/by-name/ne/next-ls/package.nix
deleted file mode 100644
index 7771bae3a195..000000000000
--- a/pkgs/by-name/ne/next-ls/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-
-  beamPackages,
-  fetchFromGitHub,
-}:
-
-beamPackages.mixRelease rec {
-  pname = "next-ls";
-  version = "0.23.2";
-
-  src = fetchFromGitHub {
-    owner = "elixir-tools";
-    repo = "next-ls";
-    tag = "v${version}";
-    hash = "sha256-2KzBOzrfoQQIqjEtYufvhT9bBibfEjNDiC+d3l5eaUc=";
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    inherit src version;
-    pname = "next-ls-deps";
-    hash = "sha256-4Rt5Q0fX+fbncvxyXdpIhgEvn9VYX/QDxDdnbanT21Q=";
-  };
-
-  removeCookie = false;
-
-  # replace installPhase to change release target
-  installPhase = ''
-    runHook preInstall
-
-    mix release --no-deps-check --path $out plain
-    makeWrapper $out/bin/plain $out/bin/nextls --add-flags "eval \"System.no_halt(true); Application.ensure_all_started(:next_ls)\""
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.elixir-tools.dev/next-ls/";
-    changelog = "https://github.com/elixir-tools/next-ls/releases/tag/v${version}";
-    description = "Language server for Elixir that just works";
-    license = lib.licenses.mit;
-    mainProgram = "nextls";
-    maintainers = [ lib.maintainers.adamcstephens ];
-    platforms = beamPackages.erlang.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4028c0e47000..b494bb1106d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1396,6 +1396,7 @@ mapAliases {
   newlib-nanoCross = throw "'newlib-nanoCross' has been renamed to/replaced by 'newlib-nano'"; # Converted to throw 2025-10-27
   newlibCross = throw "'newlibCross' has been renamed to/replaced by 'newlib'"; # Converted to throw 2025-10-27
   newt-go = fosrl-newt; # Added 2025-06-24
+  next-ls = throw "'next-ls' has been removed because it was deprecated and archived upstream. Consider using 'beamPackages.expert' instead"; # Added 2026-02-24
   nextcloud31 = throw "
     Nextcloud v31 has been removed from `nixpkgs` as the support for is dropped
     by upstream in 2025-09. Please upgrade to at least Nextcloud v32 by declaring
