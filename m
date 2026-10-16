From: "Sven Jacobs" <github@svenjacobs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: use makeBinaryWrapper
Date: Fri, 16 Oct 2026 20:34:22 +0000
Message-ID: <574973.patch.311fd8ad0843@nixpkgs.nixlore.dev>
In-Reply-To: <574973@nixpkgs.nixlore.dev>
References: <574973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574973/commits/311fd8ad0843e339a2a4b31585091f9575d72f43
X-GitHub-Login: nixpkgs-ci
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
(cherry picked from commit 02341522aee46f70149b6b134b90048add8ea62f)
---
 pkgs/by-name/es/espanso/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 89a22162a0d5..93f2f599fdce 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -19,7 +19,7 @@
   setxkbmap,
   wl-clipboard,
   wxwidgets_3_2,
-  makeWrapper,
+  makeBinaryWrapper,
   securityWrapperPath ? null,
   nix-update-script,
   stdenv,
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     kdePackages.extra-cmake-modules
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
     wxwidgets_3_2
   ];
 
