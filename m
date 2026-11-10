From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] russ: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:31:40 +0000
Message-ID: <586233.patch.e7a37da137f0@nixpkgs.nixlore.dev>
In-Reply-To: <586233@nixpkgs.nixlore.dev>
References: <586233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586233/commits/e7a37da137f07c82e7a1ac0177db44d331417895
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/russ/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/russ/package.nix b/pkgs/by-name/ru/russ/package.nix
index 08ca42aae459..472ef572b445 100644
--- a/pkgs/by-name/ru/russ/package.nix
+++ b/pkgs/by-name/ru/russ/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-G2s/IggPXfi7FXOoM5s9I9PEphYHjEdg9W1LCAxIk1M=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
   # tests are network based :(
   doCheck = false;
 
