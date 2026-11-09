From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.18.1 -> 18.18.5
Date: Mon, 09 Nov 2026 22:27:00 +0000
Message-ID: <585738.patch.2974aef11864@nixpkgs.nixlore.dev>
In-Reply-To: <585738@nixpkgs.nixlore.dev>
References: <585738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585738/commits/2974aef11864eab291731a57312efe87d61be728
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.18.5

Assisted-By: OpenAI GPT-6.1 Sol high in Paseo/0.15.3
---
 pkgs/by-name/om/omp/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 2b959bd23e56..823321fc4f63 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.18.1";
+  version = "18.18.5";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,20 +43,30 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vMdG/xSsGezg1gQcUP0brpnt5P6cRPzd/dKaaZ+5i0s=";
+    hash = "sha256-mFauJAhpcr1BHVDAuq5b5lC/X3V6RsYa0924km+Bffw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-CZAYhipisqfbsFn4181iBdMrQCccvDWcu2yCFQ/TERw=";
+    hash = "sha256-l3jkK6Qn+EY12hT7dCVoGyCu/XFsAtkbdgnX6HxXZro=";
   };
 
   postPatch = ''
     substituteInPlace packages/coding-agent/src/cli.ts \
       --replace-fail 'if (Bun.semver.order(Bun.version, MIN_BUN_VERSION) < 0)' 'if (false)'
 
+  ''
+  + lib.optionalString (lib.versionOlder rustPlatform.rust.rustc.version "1.101") ''
     substituteInPlace Cargo.toml \
       --replace-fail 'rust-version = "1.101"' 'rust-version = "1.99"'
+
+    substituteInPlace crates/pi-shell/src/bash/vm/proc.rs \
+      --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)'
+
+    substituteInPlace crates/pi-natives/src/desktop/macos/session.rs \
+      --replace-fail \
+        'displays_asleep(selector, &online_displays(), CGDisplayIsAsleep)' \
+        'displays_asleep(selector, &online_displays(), |id| CGDisplayIsAsleep(id))'
   '';
 
   # required until https://github.com/NixOS/nixpkgs/issues/255890 & https://github.com/NixOS/nixpkgs/issues/335534 are fixed
@@ -146,6 +156,10 @@ stdenv.mkDerivation (finalAttrs: {
     cargo build --release -p pi-natives ${lib.optionalString pipewireSupport "--features wayland-pipewire"}
     install -Dm755 "target/release/libpi_natives${stdenv.hostPlatform.extensions.sharedLibrary}" \
       "packages/natives/native/${addonName}"
+    bun scripts/stamp-native-version.ts \
+      "packages/natives/native/${addonName}" \
+      --version "${finalAttrs.version}" \
+      --no-sign
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       autoPatchelf -- "packages/natives/native/${addonName}"
