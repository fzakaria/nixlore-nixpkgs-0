From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reddix: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:28:51 +0000
Message-ID: <586231.patch.e5575cb416e6@nixpkgs.nixlore.dev>
In-Reply-To: <586231@nixpkgs.nixlore.dev>
References: <586231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586231/commits/e5575cb416e67a1785e0358148ee41866ee7144f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reddix/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/reddix/package.nix b/pkgs/by-name/re/reddix/package.nix
index e4ef6e91b552..71014bacd77c 100644
--- a/pkgs/by-name/re/reddix/package.nix
+++ b/pkgs/by-name/re/reddix/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-4R27KeXu7nRA7A7GLbhIf+j5RKnOrOoysoUcZH053ns=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
   checkFlags = [
     # Always pass on local but fail on ofborg
     # Might be a race between load_defaults_without_files and env_overrides
