From: "penalty1083" <121009904+penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: 0.2.102 -> 0.3.10
Date: Tue, 15 Sep 2026 12:14:51 +0000
Message-ID: <563563.patch.2fa76ab9a186@nixpkgs.nixlore.dev>
In-Reply-To: <563563@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563/commits/2fa76ab9a1861858c5055bdb9238129a31edd186
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/geph.nix |  2 +-
 pkgs/by-name/ge/geph/package.nix           | 28 +++++++---------------
 2 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/geph.nix b/nixos/modules/services/networking/geph.nix
index 731b1e1f2c4d..8c9fbd338a67 100644
--- a/nixos/modules/services/networking/geph.nix
+++ b/nixos/modules/services/networking/geph.nix
@@ -40,7 +40,7 @@ in
       serviceConfig = {
         DynamicUser = true;
         LoadCredential = "geph-config:${cfg.configFile}";
-        ExecStart = "${lib.getExe cfg.package} --config %d/geph-config";
+        ExecStart = "${lib.getExe' cfg.package "geph5-client"} --config %d/geph-config";
 
         Restart = "on-failure";
         RestartSec = 2;
diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index 014f8a9c397c..820f8adb3977 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -8,41 +8,28 @@
   openssl,
   rust-jemalloc-sys-unprefixed,
   sqlite,
-  bash,
-  coreutils,
   iproute2,
-  iptables,
+  nftables,
   nix-update-script,
 }:
 let
   binPath = lib.makeBinPath [
-    bash
-    coreutils
+    nftables
     iproute2
-    iptables
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geph5";
-  version = "0.2.102";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "geph5";
     rev = "geph5-client-v${finalAttrs.version}";
-    hash = "sha256-E3msw4yG5RxKapHBvhGEVlsJiLgysCgjAtOrJ8fGES0=";
+    hash = "sha256-hTBIl1O6FZyFCmPHmfrXFGoO4gYl22kE6t2lm8dfA9I=";
   };
 
-  cargoHash = "sha256-w+1JLxvflb8PQqNi5MnxoEcWctuaC6Ux3oNYJzB6oaE=";
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace binaries/geph5-client/src/vpn/*.sh \
-      --replace-fail 'PATH=' 'PATH=${binPath}:'
-
-    substituteInPlace binaries/geph5-client/src/vpn/linux.rs \
-      --replace-fail 'Command::new("sh")' 'Command::new("${bash}/bin/sh")' \
-      --replace-fail '/usr/bin/env ' '${lib.getExe' coreutils "env"} '
-  '';
+  cargoHash = "sha256-z2YDk3OoOP9Rw3sQYYgT5Tnf9AX46lGd0wHFC2LRS0c=";
 
   postInstall = ''
     rm -rf "$out/lib"
@@ -73,6 +60,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Wrong test
     "--skip=traffcount::tests::test_traffic_count_basic"
     # Requires network
+    "--skip=china::tests::resolve_baidu_via_alidns"
+    "--skip=vpn::macos::discovery::tests::live_primary_v4"
+    "--skip=vpn::macos::discovery::tests::live_physical_service_v4"
     "--skip=dns::tests::resolve_google"
     "--skip=tests::test_clib"
     # Never finish
@@ -103,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
     homepage = "https://github.com/geph-official/geph5";
     changelog = "https://github.com/geph-official/geph5/releases/tag/geph5-client-v${finalAttrs.version}";
-    mainProgram = "geph5-client";
+    mainProgram = "geph5";
     platforms = lib.platforms.linux ++ lib.platforms.darwin; # VPN mode is not yet available on macOS.
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
