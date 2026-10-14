From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/56] fluxer-server: unified versioning
Date: Wed, 14 Oct 2026 17:10:46 +0000
Message-ID: <574069.patch.5100c6b03464@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/5100c6b03464431e088ee6b7102f7557e89a2233
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix       |  8 +++-----
 pkgs/servers/web-apps/fluxer/api.nix         |  6 +++---
 pkgs/servers/web-apps/fluxer/app-proxy.nix   | 14 +++++++-------
 pkgs/servers/web-apps/fluxer/gateway.nix     | 19 ++++++++++---------
 pkgs/servers/web-apps/fluxer/gifs.nix        |  9 +++++----
 pkgs/servers/web-apps/fluxer/media-proxy.nix |  9 +++++----
 pkgs/servers/web-apps/fluxer/messages.nix    |  9 +++++----
 pkgs/servers/web-apps/fluxer/push.nix        |  9 +++++----
 pkgs/servers/web-apps/fluxer/snowflakes.nix  |  9 +++++----
 pkgs/servers/web-apps/fluxer/static.nix      | 10 ++++++----
 pkgs/servers/web-apps/fluxer/unfurl.nix      |  9 +++++----
 pkgs/servers/web-apps/fluxer/users.nix       |  9 +++++----
 pkgs/servers/web-apps/fluxer/versioning.json | 12 ++++++++++++
 13 files changed, 76 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/servers/web-apps/fluxer/versioning.json

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
index 842632583fe1..467279539f3a 100644
--- a/pkgs/servers/web-apps/fluxer/admin.nix
+++ b/pkgs/servers/web-apps/fluxer/admin.nix
@@ -6,16 +6,16 @@
   lib,
 }:
 let
+  versioning = lib.importJSON ./versioning.json;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-admin";
-  version = "2026.930.143634";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-88o4InXE0MgnjjaTJchPIsmlmj8/scQZOSC3GqJ++II=";
+    inherit (versioning) rev hash;
   };
 
   nativeBuildInputs = [
@@ -26,8 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
-
   buildAndTestSubdir = "fluxer_admin";
 
   # Required for the tests in https://github.com/fluxerapp/fluxer/blob/dfdfffe5de0662eb1fab9b1cc0208748825ff3eb/fluxer_admin/src/templates/components/tooltip.rs
diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index c331756226bb..96bdaf174efb 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -13,16 +13,16 @@
 let
   nodejs = nodejs_26;
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
+  versioning = lib.importJSON ./versioning.json;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluxer-api";
-  version = "2026.930.210404";
+  inherit (versioning) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-M5QhtnNjQntceGmkzmOg3HBpXIaey2Yx3Pp3PB44i9g=";
+    inherit (versioning) rev hash;
   };
 
   env.npm_config_nodedir = nodejs;
diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 07a21f8da35a..bc1d7dd62eb7 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -49,16 +49,16 @@ let
       ${lib.join "\n" (lib.map copyVendorDeps extra-dep-list)}
     '';
 
+  versioning = lib.importJSON ./versioning.json;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-app-proxy";
-  version = "2026.1001.150203";
+  inherit (versioning) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}-self-hosted@${finalAttrs.version}";
-    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+    inherit (versioning) rev hash;
   };
 
   env.npm_config_nodedir = nodejs;
@@ -85,17 +85,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRootDep = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-oePyyvGyAPl4v5DVnsFtAl+Eu4I2Q6uOu6uOFHbO1dk=";
+    hash = versioning.cargoHash;
   };
   cargoExtraDeps = [
     (rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
-      hash = "sha256-Z9N2jQtXkLPqJP2Fbu6xsNGN25XAE58CbHRm/f0uEIQ=";
+      hash = versioning.libfluxcoreHash;
       sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxcore";
     })
     (rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
-      hash = "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=";
+      hash = versioning.libfluxwebpHash;
       sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxwebp";
     })
   ];
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-PpuHVRJEO5B+D5m+BmIQErHyDmjiwwfVCSqntOs/ank=";
+    hash = versioning.appproxyPnpmHash;
   };
 
   postPatch = ''
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index 2289903cdd3c..2f8cb9f5617c 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -15,14 +15,14 @@ let
   beamPackages = beamMinimal28Packages;
   zstdStatic = zstd.override { enableStatic = true; };
 
+  versioning = lib.importJSON ./versioning.json;
+
   pname = "fluxer-gateway";
-  version = "2026.1002.120426";
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${pname}@${version}";
-    hash = "sha256-88o4InXE0MgnjjaTJchPIsmlmj8/scQZOSC3GqJ++II=";
+    inherit (versioning) rev hash;
   };
 
   copyVendorDeps =
@@ -40,23 +40,24 @@ let
 
   cargoRootDep = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-ojD7XNHV8ZULRWPSRfY13aH461d8zfiL6PU/hALS4f4=";
+    hash = versioning.cargoHash;
   };
   cargoExtraDeps = [
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=";
+      hash = versioning.guildMemberListNifHash;
       sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
     })
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=";
+      hash = versioning.pushMarkdownPlaintextHash;
       sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
     })
   ];
 in
 beamPackages.rebar3Relx {
-  inherit pname version src;
+  inherit pname src;
+  inherit (versioning) version;
 
   releaseType = "release";
   profile = "prod";
@@ -71,10 +72,10 @@ beamPackages.rebar3Relx {
 
   checkouts =
     (beamPackages.fetchRebar3Deps {
-      inherit version;
+      inherit (versioning) version;
       name = pname;
       src = "${src}/fluxer_gateway";
-      sha256 = "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI=";
+      sha256 = versioning.rebarHash;
     }).overrideAttrs
       (
         final: prev: {
diff --git a/pkgs/servers/web-apps/fluxer/gifs.nix b/pkgs/servers/web-apps/fluxer/gifs.nix
index 66e8da594c20..4eb8eff205e9 100644
--- a/pkgs/servers/web-apps/fluxer/gifs.nix
+++ b/pkgs/servers/web-apps/fluxer/gifs.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-gifs";
-  version = "2026.1002.153934";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-gIV2AU3uWiP3h31awue6h8A+P38rb5ixqoSUefCJr2k=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   buildAndTestSubdir = "fluxer_gifs";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
index bbfc1e5be625..3ce0cc76c1f1 100644
--- a/pkgs/servers/web-apps/fluxer/media-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/media-proxy.nix
@@ -14,18 +14,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-media-proxy";
-  version = "2026.1003.2520";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-NHMB7FoBK1ccg8rt94NwN8FMsHSPQSCH1YPN2p2gnKU=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   buildAndTestSubdir = "fluxer_media_proxy";
 
   nativeBuildInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
index 59f86da4bdf9..8ee3f1b7923e 100644
--- a/pkgs/servers/web-apps/fluxer/messages.nix
+++ b/pkgs/servers/web-apps/fluxer/messages.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-messages";
-  version = "2026.1001.150214";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   cargoBuildFlags = [
     "--features"
     "scylla"
diff --git a/pkgs/servers/web-apps/fluxer/push.nix b/pkgs/servers/web-apps/fluxer/push.nix
index a5780fca2422..9c7ebf8dbe82 100644
--- a/pkgs/servers/web-apps/fluxer/push.nix
+++ b/pkgs/servers/web-apps/fluxer/push.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-push";
-  version = "2026.1001.150158";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   buildAndTestSubdir = "fluxer_push";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/snowflakes.nix b/pkgs/servers/web-apps/fluxer/snowflakes.nix
index f543d98e8fa1..fb5193ac0423 100644
--- a/pkgs/servers/web-apps/fluxer/snowflakes.nix
+++ b/pkgs/servers/web-apps/fluxer/snowflakes.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-snowflakes";
-  version = "2026.1001.150225";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   buildAndTestSubdir = "fluxer_snowflakes";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/static.nix b/pkgs/servers/web-apps/fluxer/static.nix
index 17a43624ff60..4e38d2cfc688 100644
--- a/pkgs/servers/web-apps/fluxer/static.nix
+++ b/pkgs/servers/web-apps/fluxer/static.nix
@@ -3,21 +3,23 @@
   stdenv,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluxer-static";
-  version = "2026.929.230311";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-3RNQ0hjTiYuiXnR9281R52a7sUzKwQD5Y52nEFD7gI8=";
+    inherit (versioning) rev hash;
   };
 
   installPhase = ''
     mkdir -p $out/share/fluxer-static
 
-    cp -r fluxer_static/{avatars,badges,desktop,embeds,emoji,web} $out/share/fluxer-static
+    cp -r fluxer_static/* $out/share/fluxer-static
   '';
 
   meta = {
diff --git a/pkgs/servers/web-apps/fluxer/unfurl.nix b/pkgs/servers/web-apps/fluxer/unfurl.nix
index c5013ef28985..f17f8ff1b17b 100644
--- a/pkgs/servers/web-apps/fluxer/unfurl.nix
+++ b/pkgs/servers/web-apps/fluxer/unfurl.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-unfurl";
-  version = "2026.1001.150204";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   buildAndTestSubdir = "fluxer_unfurl";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
index 54117ef83f6c..c74c4b1a540c 100644
--- a/pkgs/servers/web-apps/fluxer/users.nix
+++ b/pkgs/servers/web-apps/fluxer/users.nix
@@ -4,18 +4,19 @@
   rustPlatform,
   lib,
 }:
+let
+  versioning = lib.importJSON ./versioning.json;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-users";
-  version = "2026.1002.162104";
+  inherit (versioning) version cargoHash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-5e0fVr4DTvvajjB0vaT+1j1XsZ0pQ4FA9ieSca9MqjY=";
+    inherit (versioning) rev hash;
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
   cargoBuildFlags = [
     "--features"
     "scylla"
diff --git a/pkgs/servers/web-apps/fluxer/versioning.json b/pkgs/servers/web-apps/fluxer/versioning.json
new file mode 100644
index 000000000000..34145b269b75
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/versioning.json
@@ -0,0 +1,12 @@
+{
+    "rev": "973aaced96098b77b8dd58c29405905bc999cd5a",
+    "version": "2026.1003.xxx",
+    "hash": "sha256-uDxYn5eWKExMWTNI/MYQNuvqMte01Q0CVFdo9N5JuaU=",
+    "cargoHash": "sha256-eGDObxKXGIDUG/7MC3QgOrHGuvThc5eOvTrJwvfAIak=",
+    "libfluxcoreHash": "sha256-Z9N2jQtXkLPqJP2Fbu6xsNGN25XAE58CbHRm/f0uEIQ=",
+    "libfluxwebpHash": "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=",
+    "guildMemberListNifHash": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
+    "pushMarkdownPlaintextHash": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=",
+    "appproxyPnpmHash": "sha256-vn4Mkzgh0b+xTbqQDwqGBe1RHQTHyA4YQXEUmUhD2/M=",
+    "rebarHash": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
+}
\ No newline at end of file
