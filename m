From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] Revert "hdr10plus: decouple the src from hdr10plus_tool"
Date: Thu, 31 Jul 2025 00:44:02 +0000
Message-ID: <429719.patch.8acee0c6a9bb@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/8acee0c6a9bb1f24a28123cc0543ccf06539c53b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7f75ff0da259ffaa91c2864bbcdbcdc08cef5663.\

This is no longer needed as staging has cargo-c 0.10.14.
The workaround was for https://github.com/NixOS/nixpkgs/pull/426181#issuecomment-3092161469
---
 pkgs/by-name/hd/hdr10plus/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index ee57905180f1..1c466b21851a 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -4,7 +4,6 @@
   rust,
   rustPlatform,
   hdr10plus_tool,
-  fetchFromGitHub,
   cargo-c,
   fontconfig,
 }:
@@ -17,26 +16,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "hdr10plus";
-  # Version of the library, not the tool
-  # See https://github.com/quietvoid/hdr10plus_tool/blob/main/hdr10plus/Cargo.toml
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "quietvoid";
-    repo = "hdr10plus_tool";
-    # repo release snapshots are versioned per the tool
-    # https://github.com/quietvoid/hdr10plus_tool/releases/latest
-    tag = "1.7.0";
-    hash = "sha256-eueB+ZrOrnySEwUpCTvC4qARCsDcHJhm088XepLTlOE=";
-  };
-
-  cargoHash = "sha256-3D0HjDtKwYoi9bpQnosC/TPNBjfiWi5m1CH1eGQpGg0=";
+  version = "2.1.4";
 
   outputs = [
     "out"
     "dev"
   ];
 
+  inherit (hdr10plus_tool) src cargoDeps cargoHash;
+
   nativeBuildInputs = [ cargo-c ];
   buildInputs = [ fontconfig ];
 
