From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hdr10plus: decouple the src from hdr10plus_tool
Date: Thu, 17 Jul 2025 19:07:02 +0000
Message-ID: <426181.patch.3d98b33c3842@nixpkgs.nixlore.dev>
In-Reply-To: <426181@nixpkgs.nixlore.dev>
References: <426181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426181/commits/3d98b33c3842affcc4994c4395d4da5dc228500a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason for this is cargo-c latest version is not available in master yet.
This will need to be reverted in staging once https://github.com/NixOS/nixpkgs/pull/413726 is merged

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/hd/hdr10plus/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index 1c466b21851a..ee57905180f1 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -4,6 +4,7 @@
   rust,
   rustPlatform,
   hdr10plus_tool,
+  fetchFromGitHub,
   cargo-c,
   fontconfig,
 }:
@@ -16,15 +17,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "hdr10plus";
-  version = "2.1.4";
+  # Version of the library, not the tool
+  # See https://github.com/quietvoid/hdr10plus_tool/blob/main/hdr10plus/Cargo.toml
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "quietvoid";
+    repo = "hdr10plus_tool";
+    # repo release snapshots are versioned per the tool
+    # https://github.com/quietvoid/hdr10plus_tool/releases/latest
+    tag = "1.7.0";
+    hash = "sha256-eueB+ZrOrnySEwUpCTvC4qARCsDcHJhm088XepLTlOE=";
+  };
+
+  cargoHash = "sha256-3D0HjDtKwYoi9bpQnosC/TPNBjfiWi5m1CH1eGQpGg0=";
 
   outputs = [
     "out"
     "dev"
   ];
 
-  inherit (hdr10plus_tool) src cargoDeps cargoHash;
-
   nativeBuildInputs = [ cargo-c ];
   buildInputs = [ fontconfig ];
 
