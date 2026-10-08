From: "TimaFrolov" <tima1911@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: set default TZDIR
Date: Thu, 08 Oct 2026 09:55:20 +0000
Message-ID: <571665.patch.b9729403c66a@nixpkgs.nixlore.dev>
In-Reply-To: <571665@nixpkgs.nixlore.dev>
References: <571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571665/commits/b9729403c66abe1ca5214d947efe53ed186edf0a
X-GitHub-Login: TimaFrolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper added in #507419 strips TZDIR, so apps launched by Hyprland
on NixOS might crash if they require zoneinfo. This sets TZDIR to
tzdata's zoneinfo dir via --set-default so the user's TZDIR takes
precedence in case they are not using security wrapper.

Resolves #526193
---
 pkgs/by-name/hy/hyprland/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 163dba3f7589..283f2459e74d 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -39,6 +39,7 @@
   readline,
   systemd,
   tomlplusplus,
+  tzdata,
   udis86,
   uwsm,
   wayland,
@@ -211,6 +212,7 @@ customStdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     ${optionalString wrapRuntimeDeps ''
       wrapProgram $out/bin/Hyprland \
+        --set-default TZDIR ${tzdata}/share/zoneinfo \
         --suffix PATH : ${
           makeBinPath [
             binutils
