From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aerc: remove explicit `patchShebangs` call from `postFixup`
Date: Tue, 28 Oct 2025 20:07:20 +0000
Message-ID: <456559.patch.db963111bab2@nixpkgs.nixlore.dev>
In-Reply-To: <456559@nixpkgs.nixlore.dev>
References: <456559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456559/commits/db963111bab2d911961cc9185d348806cf796869
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shebangs were already patched in `fixupPhase`, so this step is redundant
and doing nothing
---
 pkgs/by-name/ae/aerc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 878962a650ec..00158486e02e 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -80,7 +80,6 @@ buildGoModule (finalAttrs: {
           dante
         ]
       }
-    patchShebangs $out/libexec/aerc/filters
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
