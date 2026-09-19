From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 08:16:55 +0000
Message-ID: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
In-Reply-To: <564824@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824/commits/08db0d94eca83a73e6f5743da9a624ac87aba547
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream, proper functioning of auto_connect requires the
presence of relays.json in $MULLVAD_RESOURCE_DIR. Closes #533367.
---
 pkgs/by-name/mu/mullvad/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index 5f884993d310..36c855fd142f 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -13,6 +13,7 @@
   protobuf,
   rust-jemalloc-sys,
   versionCheckHook,
+  makeBinaryWrapper,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -69,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     pkg-config
     protobuf
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -94,6 +96,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish $compdir/mullvad.fish
   '';
 
+  preFixup = ''
+    declare MULLVAD_RESOURCE_DIR=$out/share/mullvad/resources/
+    install -Dm444 dist-assets/relays/relays.json $MULLVAD_RESOURCE_DIR/relays.json
+    wrapProgram $out/bin/mullvad-daemon --set-default MULLVAD_RESOURCE_DIR $MULLVAD_RESOURCE_DIR
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   doInstallCheck = true;
