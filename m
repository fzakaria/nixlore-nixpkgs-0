From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lianad: fix build with system sqlite
Date: Sat, 14 Nov 2026 13:01:02 +0000
Message-ID: <588161.patch.a322eed05592@nixpkgs.nixlore.dev>
In-Reply-To: <588161@nixpkgs.nixlore.dev>
References: <588161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588161/commits/a322eed05592e206addf20ef7678d6a7d693630d
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/lianad/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
index 3ccef1790163..07690dc17e87 100644
--- a/pkgs/by-name/li/lianad/package.nix
+++ b/pkgs/by-name/li/lianad/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   udev,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-zz0hqOrk74FD2ct4LIDJJJRNxwR/6OXk3PUJFBYX0AA=";
 
-  buildInputs = [ udev ];
+  buildInputs = [
+    udev
+    sqlite
+  ];
 
   buildAndTestSubdir = "lianad";
 
