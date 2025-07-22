From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] greetd: add update script
Date: Tue, 22 Jul 2025 19:14:06 +0000
Message-ID: <427540.patch.b4704ef13e2f@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/b4704ef13e2fc440e453ebcf29c6dbe60b86655d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greetd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index 2cc5aa18ad13..06642f98b4a1 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -5,6 +5,7 @@
   pam,
   scdoc,
   installShellFiles,
+  nix-update-script,
   # legacy passthrus
   gtkgreet,
   qtgreet,
@@ -59,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     }
     // {
       greetd = warnPassthru "greetd" finalAttrs.finalPackage;
+      updateScript = nix-update-script { };
     };
 
   meta = {
