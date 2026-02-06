From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nurl: 0.3.13 -> 0.4.0
Date: Fri, 06 Feb 2026 16:47:52 +0000
Message-ID: <487687.patch.89b15f091835@nixpkgs.nixlore.dev>
In-Reply-To: <487687@nixpkgs.nixlore.dev>
References: <487687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487687/commits/89b15f09183506c3f5b7f3decfa399ca636100b1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/nurl/compare/v0.3.13...v0.4.0

Changelog: https://github.com/nix-community/nurl/blob/v0.4.0/CHANGELOG.md
---
 pkgs/by-name/nu/nurl/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nu/nurl/package.nix b/pkgs/by-name/nu/nurl/package.nix
index 0211d0575337..dfbd103ab7b4 100644
--- a/pkgs/by-name/nu/nurl/package.nix
+++ b/pkgs/by-name/nu/nurl/package.nix
@@ -11,24 +11,27 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nurl";
-  version = "0.3.13";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nurl";
     rev = "v${version}";
-    hash = "sha256-rVqF+16esE27G7GS55RT91tD4x/GAzfVlIR0AgSknz0=";
+    hash = "sha256-BxtvT2k4mErYPU9lNpZlat9ULI2wKXQToic7+PgkCSk=";
   };
 
-  cargoHash = "sha256-OUJGxNqytwz7530ByqkanpseVJJXAea/L2GIHnuSIqk=";
+  cargoHash = "sha256-4ACuHFzfuF4JWU0cPAJO+RPiA1HZ6o3b8K0C4NWJHmM=";
 
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
   ];
 
-  # tests require internet access
-  doCheck = false;
+  # disable tests that require internet access
+  checkFlags = [
+    "--skip=integration"
+    "--skip=verify_outputs"
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/nurl \
