From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-keeper: fix build with system aws-lc
Date: Tue, 10 Nov 2026 20:57:01 +0000
Message-ID: <586391.patch.c64be82364d4@nixpkgs.nixlore.dev>
In-Reply-To: <586391@nixpkgs.nixlore.dev>
References: <586391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586391/commits/c64be82364d469e91ec9c520240938086a507f2e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/task-keeper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
index f143d4e6d9ea..4d4e57ccec45 100644
--- a/pkgs/by-name/ta/task-keeper/package.nix
+++ b/pkgs/by-name/ta/task-keeper/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   just,
+  aws-lc,
   openssl,
   pkg-config,
   runCommand,
@@ -26,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   cargoHash = "sha256-Cii5zW7U7dQmKvZp5zjEvWAc60XdDCMRRIRcwvx728E=";
 
