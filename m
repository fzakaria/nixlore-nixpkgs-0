From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] bzip2: Add output types and mainProgram
Date: Sat, 08 Nov 2025 15:15:32 +0000
Message-ID: <459780.patch.f3b75c03a656@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/f3b75c03a65677b37f5ff5cde3e490cf6c99b006
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/bzip2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 34ba76acc1e0..627c94f5ceed 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -79,6 +79,15 @@ stdenv.mkDerivation (
       pkgConfigModules = [ "bzip2" ];
       platforms = platforms.all;
       maintainers = with maintainers; [ mic92 ];
+      outputs = {
+        bin = {
+          type = packageTypes.application;
+          mainProgram = "bzip2";
+        };
+        out = {
+          type = packageTypes.library;
+        };
+      };
     };
   }
 )
