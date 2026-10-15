From: "Sven Jacobs" <github@svenjacobs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: use makeBinaryWrapper
Date: Thu, 15 Oct 2026 17:14:28 +0000
Message-ID: <574531.patch.02341522aee4@nixpkgs.nixlore.dev>
In-Reply-To: <574531@nixpkgs.nixlore.dev>
References: <574531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574531/commits/02341522aee46f70149b6b134b90048add8ea62f
X-GitHub-Login: svenjacobs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.espanso points its capability wrapper (security.wrappers.espanso)
at bin/espanso of espanso-wayland. That file is a wrapProgram bash script,
so since #570085 the ensure-wrapper-integrity check fails and any system
with services.espanso and espanso-wayland no longer builds.

With makeBinaryWrapper, bin/espanso is an ELF, which passes the check and
no longer runs a shell with the granted capabilities. The PATH additions
still apply, and the capabilities still reach .espanso-wrapped because the
security wrapper raises them as ambient.

Pointing the module at .espanso-wrapped instead would drop the PATH
additions, so the package side is the better place to fix it (same as
hyprland in #573247).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/es/espanso/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index b542ea65ce3a..852e62f35e02 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -20,7 +20,7 @@
   setxkbmap,
   wl-clipboard,
   wxwidgets_3_2,
-  makeWrapper,
+  makeBinaryWrapper,
   securityWrapperPath ? null,
   nix-update-script,
   stdenv,
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     kdePackages.extra-cmake-modules
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
     wxwidgets_3_2
   ];
 
