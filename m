From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entt: 3.14.0 -> 3.16.0
Date: Tue, 27 Jan 2026 06:34:44 +0000
Message-ID: <484290.patch.6ede697335a3@nixpkgs.nixlore.dev>
In-Reply-To: <484290@nixpkgs.nixlore.dev>
References: <484290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484290/commits/6ede697335a3445e725d663844e274aba9e5df0b
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commits bumps entt to 3.16.0, Additionally, upstream changed the
install target to be opt-in via the `ENTT_INSTALL` flag, so we set that
to `ON`.

Fixes #479163
---
 pkgs/by-name/en/entt/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entt/package.nix b/pkgs/by-name/en/entt/package.nix
index 0db42a3a6d18..d41c37d20166 100644
--- a/pkgs/by-name/en/entt/package.nix
+++ b/pkgs/by-name/en/entt/package.nix
@@ -6,17 +6,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "entt";
-  version = "3.14.0";
+  version = "3.16.0";
 
   src = fetchFromGitHub {
     owner = "skypjack";
     repo = "entt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IPAM7fr/tvSOMKWUbXbloNAnlp5t7J0ynSsTMZ2jKYs=";
+    hash = "sha256-i4K7NigYPYAOsVLhtjQJFmm9LoWiTg39F8SIBRuv4Vg=";
   };
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [ "-DENTT_INSTALL=ON" ];
+
   meta = {
     homepage = "https://github.com/skypjack/entt";
     description = "Header-only, tiny and easy to use library for game programming and much more written in modern C++";
