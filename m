From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencode: mark broken for x86_64-darwin
Date: Mon, 23 Mar 2026 09:51:03 +0000
Message-ID: <502491.patch.5c2b36863bf3@nixpkgs.nixlore.dev>
In-Reply-To: <502491@nixpkgs.nixlore.dev>
References: <502491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502491/commits/5c2b36863bf37dc77f2d69951e8ad6acb3d4223b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 26b1af4113d0..9e66724008b6 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -175,5 +175,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "x86_64-darwin"
     ];
     mainProgram = "opencode";
+    badPlatforms = [
+      # Broken as 2026-04-23, errors as:
+      # CPU lacks AVX support, strange crashes may occur. Reinstall Bun
+      "x86_64-darwin"
+    ];
   };
 })
