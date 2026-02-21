From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: 0.10.3 -> 0.11.0
Date: Sat, 21 Feb 2026 04:32:18 +0000
Message-ID: <492665.patch.5a747bdfd9f4@nixpkgs.nixlore.dev>
In-Reply-To: <492665@nixpkgs.nixlore.dev>
References: <492665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492665/commits/5a747bdfd9f4e404da26358eb24d00e2c1dd43b6
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2605.section.md  |  2 ++
 pkgs/by-name/ru/rustic/package.nix               | 16 +++++++++++++---
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 078e9450c989..2632b2187e78 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -72,6 +72,8 @@
 
 - `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
 
+- `rustic` was upgraded to `0.11.x`, which contains breaking [changes to command-line parameters and configuration file](https://rustic.cli.rs/docs/breaking_changes.html#0110).
+
 - The packages `iw` and `wirelesstools` (`iwconfig`, `iwlist`, etc.) are no longer installed implicitly if wireless networking has been enabled.
 
 - `services.kubernetes.addons.dns.coredns` has been renamed to `services.kubernetes.addons.dns.corednsImage` and now expects a
diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index e4e306e5589d..f2c76c47c080 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -5,23 +5,26 @@
   rustPlatform,
   installShellFiles,
   nix-update-script,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustic";
-  version = "0.10.3";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "rustic-rs";
     repo = "rustic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MYl6tcCpWsyU38YSXpK3uFaDpS351ct89JIXhvpVu+Q=";
+    hash = "sha256-2xSQ+nbP7/GsIWvj9sgG+jgIIIesfEW8T9z5Tijd90E=";
   };
 
-  cargoHash = "sha256-RIkOyx1paYKeytNPAcD402hBQi36gys+6lMnmoR24L8=";
+  cargoHash = "sha256-4yiWIlibYldr3qny0KRRIHBqHCx6R9gDiiheGkJrwEY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [ tzdata ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd rustic \
       --bash <($out/bin/rustic completions bash) \
@@ -29,6 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/rustic completions zsh)
   '';
 
+  # We set TZDIR to avoid this warning during unit tests:
+  # > [WARN] could not find zoneinfo, concatenated tzdata or bundled time zone database
+  # This warning causes the check phase to fail.
+  preCheck = ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
