From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arti: 2.7.0 -> 2.8.0
Date: Thu, 05 Nov 2026 16:30:22 +0000
Message-ID: <583677.patch.2fc6859a8669@nixpkgs.nixlore.dev>
In-Reply-To: <583677@nixpkgs.nixlore.dev>
References: <583677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583677/commits/2fc6859a8669da4d440cfc24a14b60d1cb4fc891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades Arti from 2.7.0 to 2.8.0, which includes a number of
improvements as well as security fixes.

This upgrade also contains a small fix for equix, because the upstream
commit b0d9cca made a fix with which cargo-auditable is unhappy.
The upstream fix however is good and the problem is a well-known bug
in the cargo-auditable tooling, for which we already apply fixes right
within this package.

Fixes:
RUSTSEC-2026-0385, RUSTSEC-2026-0387, RUSTSEC-2026-0391,
RUSTSEC-2026-0403, RUSTSEC-2026-0399, RUSTSEC-2026-0396,
RUSTSEC-2026-0406, RUSTSEC-2026-0395, RUSTSEC-2026-0405,
RUSTSEC-2026-0404, RUSTSEC-2026-0397, RUSTSEC-2026-0402,
RUSTSEC-2026-0400, RUSTSEC-2026-0401, TROVE-2026-070

Release announcement:
https://blog.torproject.org/arti_2_8_0_released/

Changelog:
https://gitlab.torproject.org/tpo/core/arti/-/blob/main/CHANGELOG.md

(cherry picked from commit 0945dd9b6c4abf8794de4c1ff35dd072d5c89724)
---
 pkgs/by-name/ar/arti/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arti/package.nix b/pkgs/by-name/ar/arti/package.nix
index 8e69f3e6c3db..df6943ce9679 100644
--- a/pkgs/by-name/ar/arti/package.nix
+++ b/pkgs/by-name/ar/arti/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arti";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "core";
     repo = "arti";
     tag = "arti-v${finalAttrs.version}";
-    hash = "sha256-28s2BnesadPGm1gQDxzIqSgGaUd8ZgoTpKK3WXBRU9Q=";
+    hash = "sha256-InCAlqPG2p5q049aiPgMZu32LWZQbaqd06amnxrKcEo=";
   };
 
   # Working around a bug in cargo that appears with cargo-auditable, see
@@ -31,10 +31,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"http"' '"dep:http"' \
       --replace-fail '"tokio-util"' '"dep:tokio-util"' \
       --replace-fail '"opentelemetry-appender-tracing",' ""
+
+    substituteInPlace crates/equix/Cargo.toml \
+      --replace-fail '"dep:visibility"' '"visibility"'
   '';
 
   buildAndTestSubdir = "crates/arti";
-  cargoHash = "sha256-g+t5X1t0koUzqoHpY8+lncqRobdDuZggXtD3HRk9ryE=";
+  cargoHash = "sha256-grgIqU1gw1UqeGgR4aR7cAOxBW91F12bHMgOj4pgLcY=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
