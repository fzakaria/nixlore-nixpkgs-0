From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: 3.0.5 -> 3.2.0
Date: Fri, 06 Nov 2026 01:22:11 +0000
Message-ID: <583839.patch.0db8a64dfccd@nixpkgs.nixlore.dev>
In-Reply-To: <583839@nixpkgs.nixlore.dev>
References: <583839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583839/commits/0db8a64dfccd09dff90045175764af4dbc755223
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from linked openssl to calling its CLI.
---
 pkgs/by-name/gp/gpauth/package.nix   | 10 ++++++++++
 pkgs/by-name/gp/gpclient/package.nix | 11 ++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 37455c94dfc9..b990f4b47de1 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -3,6 +3,7 @@
   lib,
   gpclient,
   glib-networking,
+  makeBinaryWrapper,
   openssl,
   pkg-config,
   perl,
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = "apps/gpauth";
 
   nativeBuildInputs = [
+    makeBinaryWrapper
     perl
     pkg-config
   ]
@@ -46,6 +48,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=cli::tests::client_version_arg_sets_profile_client_version"
   ];
 
+  dontWrapGApps = true;
+
+  postFixup = ''
+    wrapProgram "$out/bin/gpauth" \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix PATH : "${lib.makeBinPath [ openssl ]}"
+  '';
+
   passthru = {
     tests.runtime-tls = nixosTests.gpauth-tls;
   };
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index eaeb22ec759b..3fce0b521533 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -46,6 +46,7 @@ let
     [
       coreutils
       gawk
+      openssl
       unixtools.ps
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -62,17 +63,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
-  version = "3.0.5";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QQPi7ex/VwVhyBrgRaJugJog7x3WbatDgD7gdNkmxr0=";
+    hash = "sha256-nQl+zXsO+8hxZ+RLPA+hxEX7FhM2GN22Qb1sTFxvPKk=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-bMLbvofHnGOcydcLJVZJt54sAXLPayNu8hl2zETx8uI=";
+  cargoHash = "sha256-CqcGbfsIMSnCYUwvgC+jXDINJr9zaLHgc8VsOmHT1go=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--use-github-releases" ];
@@ -126,6 +127,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=connect::args::tests::stdin_host_id_sets_profile_runtime_identity_seed"
     "--skip=connect::flow_tests::"
     "--skip=session::tests::builds_session_context_from_os_profile"
+
+    # Automatically allocated build UIDs have no user database entry on Darwin.
+    # https://github.com/yuezk/GlobalProtect-openconnect/pull/696
+    "--skip=connect::gateway::tests::explicit_hip_user_resolves_to_the_selected_account"
   ];
 
   patches = [
