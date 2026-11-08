From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] russ: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:08 +0000
Message-ID: <585126.patch.404d41cf6583@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/404d41cf6583726243b99befa994daa8cdd40673
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ru/russ/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ru/russ/package.nix b/pkgs/by-name/ru/russ/package.nix
index 08ca42aae459..5583d26060f4 100644
--- a/pkgs/by-name/ru/russ/package.nix
+++ b/pkgs/by-name/ru/russ/package.nix
@@ -2,12 +2,16 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage {
   pname = "russ";
   version = "0.5.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ckampfe";
     repo = "russ";
@@ -17,6 +21,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-G2s/IggPXfi7FXOoM5s9I9PEphYHjEdg9W1LCAxIk1M=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
   # tests are network based :(
   doCheck = false;
 
