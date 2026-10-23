From: "MIME" <mime@m1m3.invalid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.13.3 -> 0.14.1
Date: Fri, 23 Oct 2026 10:56:34 +0000
Message-ID: <577758.patch.8f100775e19e@nixpkgs.nixlore.dev>
In-Reply-To: <577758@nixpkgs.nixlore.dev>
References: <577758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577758/commits/8f100775e19e4621054ba77a080eb4a60777b984
X-GitHub-Login: m1m3-50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update version from 0.13.3 to 0.14.1
- Add pipewire to buildInputs (new dependency for libspa-sys)
- Update source hash and cargoHash
---
 pkgs/by-name/sp/spotifast/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 1c9051ff9a6b..3a1f1fc186ba 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -13,6 +13,7 @@
   rcodesign,
   alsa-lib,
   libpulseaudio,
+  pipewire,
   libGL,
   libx11,
   libxkbcommon,
@@ -37,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.13.3";
+  version = "0.14.1";
 
   __structuredAttrs = true;
 
@@ -45,10 +46,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-tYncFZI6m7W+ACj9wizmQUrFktDI3SR9dSQ0uS7iIg0=";
+    hash = "sha256-RYeHaD3c5UfkF3f7dsfMlyKNL4u2CPBO2Zxq0bUg5x0=";
   };
 
-  cargoHash = "sha256-ztN4srFKTtR78NPQiotOvYcrmPrL9SXo8qWluBs8WmE=";
+  cargoHash = "sha256-olyivbujtAcdAoJwBPIeW7OxpRABH11Fc0aqHtezz4I=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
@@ -80,6 +81,7 @@ rustPlatform.buildRustPackage rec {
     lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
       libpulseaudio
+      pipewire
       libGL
       libx11
     ]
