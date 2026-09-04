From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: use system openssl
Date: Fri, 04 Sep 2026 05:07:22 +0000
Message-ID: <559744.patch.63666b164abb@nixpkgs.nixlore.dev>
In-Reply-To: <559744@nixpkgs.nixlore.dev>
References: <559744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559744/commits/63666b164abbea550e076b7be9fa3c6063028260
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsMusl.wezterm`, regressed by
https://github.com/wezterm/wezterm/pull/8028

before pull/8028, all linux targets used the system openssl.
this is known to work on nixpkgs. the vendored openssl, on the other
hand, introduced an implicit build-time dependency on `perl` which we
don't provide. this new dependency went undetected precisely because it
was specific only to one platform. only by not special-casing platforms
can we generalize over them, which is the actual way to support every
platform.
---
 pkgs/by-name/we/wezterm/headless.nix | 2 ++
 pkgs/by-name/we/wezterm/package.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/wezterm/headless.nix b/pkgs/by-name/we/wezterm/headless.nix
index 96d0f6fcaf46..efe74044e367 100644
--- a/pkgs/by-name/we/wezterm/headless.nix
+++ b/pkgs/by-name/we/wezterm/headless.nix
@@ -32,4 +32,6 @@ rustPlatform.buildRustPackage {
     install -Dm644 assets/shell-integration/wezterm.sh -t $out/etc/profile.d
     install -Dm644 ${wezterm.passthru.terminfo}/share/terminfo/w/wezterm -t $out/share/terminfo/w
   '';
+
+  env.OPENSSL_NO_VENDOR = 1;
 }
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 1d4e86d86894..11286250eb45 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -134,6 +134,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # notifications require that the app bundle be codesigned (beyond the linker-signing that happens automatically for the executable)
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin "rcodesign sign $out/Applications/WezTerm.app";
 
+  env.OPENSSL_NO_VENDOR = 1;
+
   passthru = {
     # the headless variant is useful when deploying wezterm's mux server on remote severs
     headless = import ./headless.nix {
