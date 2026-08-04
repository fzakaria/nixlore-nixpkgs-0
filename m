From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.4.7 -> 0.5.9
Date: Tue, 04 Aug 2026 12:01:32 +0000
Message-ID: <549121.patch.4d46b04cbeeb@nixpkgs.nixlore.dev>
In-Reply-To: <549121@nixpkgs.nixlore.dev>
References: <549121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549121/commits/4d46b04cbeebbdc8d6bd636566bfd0f0abdc075b
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raphamorim/rio/releases/tag/v0.5.9

Assisted-by: Oh My Pi (claude-opus-5)
---
 pkgs/by-name/ri/rio/package.nix | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index f5717869361b..9db389175f47 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -51,24 +51,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rio";
-  version = "0.4.7";
+  version = "0.5.9";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vlNt8hBb1fhO5tEAID5WXMc7I0k9vn6/L45nkTXS6Qg=";
+    hash = "sha256-gZW7qPGDxM9+ZKHBJssGH3xvdpStXAzazwNQK/FaIfk=";
   };
 
-  cargoHash = "sha256-8qVS9wINEBLKKWbylG3sHO+oqnLvsa1wgN0OOHFzOBM=";
-
-  # The 0.4.7 "update to rust 1.96" bump (raphamorim/rio@6a11aa33c7) only made
-  # clippy-style refactors that build on older rustc; the MSRV pin is cosmetic.
-  # Lower it so nixpkgs' rustc (1.95) can build rio.
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail 'rust-version = "1.96.0"' 'rust-version = "1.95.0"'
-  '';
+  cargoHash = "sha256-a3JO5CQ8nGucXEWdO5jZD4xPOs9SQlHvI9kjd94nGNc=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
@@ -100,8 +92,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ ] ++ lib.optional withX11 "x11" ++ lib.optional withWayland "wayland";
 
   checkFlags = [
-    # Fail to run in sandbox environment.
-    "--skip=sys::unix::eventedfd::EventedFd"
+    # These build "dead" contexts, which carry the placeholder shell PID 1.
+    # Dropping one sends SIGHUP to that PID, and the builder is PID 1 inside the
+    # sandbox, so the tests kill the build. Workaround until
+    # https://github.com/raphamorim/rio/pull/1812 is merged.
+    "--skip=context::test::"
+    "--skip=context::title::test::test_update_title"
   ];
 
   postInstall = ''
@@ -109,8 +105,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -D -m 644 misc/logo.svg \
                       $out/share/icons/hicolor/scalable/apps/rio.svg
 
-    install -dm 755 "$terminfo/share/terminfo/r/"
-    tic -xe rio,rio-direct -o "$terminfo/share/terminfo" misc/rio.terminfo
+    install -dm 755 "$terminfo/share/terminfo"
+    tic -xe xterm-rio,rio -o "$terminfo/share/terminfo" misc/rio.terminfo
     mkdir -p $out/nix-support
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
 
