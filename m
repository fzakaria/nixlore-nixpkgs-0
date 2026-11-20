From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] repgrep: use compound license metadata
Date: Fri, 20 Nov 2026 16:29:59 +0000
Message-ID: <590904.patch.574224b03ff5@nixpkgs.nixlore.dev>
In-Reply-To: <590904@nixpkgs.nixlore.dev>
References: <590904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590904/commits/574224b03ff513880964ef0051c40f4cd2b63393
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/re/repgrep/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/repgrep/package.nix b/pkgs/by-name/re/repgrep/package.nix
index d245b48753fd..d9de769c86f6 100644
--- a/pkgs/by-name/re/repgrep/package.nix
+++ b/pkgs/by-name/re/repgrep/package.nix
@@ -54,11 +54,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Interactive replacer for ripgrep that makes it easy to find and replace across files on the command line";
     homepage = "https://github.com/acheronfail/repgrep";
     changelog = "https://github.com/acheronfail/repgrep/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      asl20
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+        unlicense
+      ];
     maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "rgr";
   };
