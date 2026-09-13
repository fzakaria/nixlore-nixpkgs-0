From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: fix rust 1.98 compatibility
Date: Sun, 13 Sep 2026 03:25:12 +0000
Message-ID: <562759.patch.abe9f7ea5c4f@nixpkgs.nixlore.dev>
In-Reply-To: <562759@nixpkgs.nixlore.dev>
References: <562759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562759/commits/abe9f7ea5c4ffc5bdf2c1c63fdf274d0795019b1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 57d6f9303975..7d9e7a2b08cf 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -86,6 +86,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
   };
 
+  # Fix rust 1.98 compatibility
+  postPatch = ''
+    substituteInPlace src/trace.rs --replace-fail 'use futures::StreamExt as _;' ""
+  '';
+
   doCheck = true;
   checkType = "debug";
 
