From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-check-deps: fix build by adding system libs
Date: Fri, 06 Nov 2026 03:45:55 +0000
Message-ID: <583855.patch.a9dc3058ec62@nixpkgs.nixlore.dev>
In-Reply-To: <583855@nixpkgs.nixlore.dev>
References: <583855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583855/commits/a9dc3058ec623a3e7f095e9d5ebef77ebfaf9dfa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nix-check-deps/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ni/nix-check-deps/package.nix b/pkgs/by-name/ni/nix-check-deps/package.nix
index 7b9831d97a99..8b8121210372 100644
--- a/pkgs/by-name/ni/nix-check-deps/package.nix
+++ b/pkgs/by-name/ni/nix-check-deps/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
   unstableGitUpdater,
 }:
 
@@ -9,6 +11,8 @@ rustPlatform.buildRustPackage {
   pname = "nix-check-deps";
   version = "0-unstable-2025-04-09";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "GrimmTheShrimp";
     repo = "nix-check-deps";
@@ -18,6 +22,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-1fazKGz3PtyTvcIW+PY/LwYc6JlErSO9ZFisTUXJdhc=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
