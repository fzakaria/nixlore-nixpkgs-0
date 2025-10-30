From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aerc: remove explicit `patchShebangs` call from `postFixup`
Date: Thu, 30 Oct 2025 13:18:56 +0000
Message-ID: <456991.patch.4d447f838a54@nixpkgs.nixlore.dev>
In-Reply-To: <456991@nixpkgs.nixlore.dev>
References: <456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456991/commits/4d447f838a54222c372c77399107c9c95be92e36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shebangs were already patched in `fixupPhase`, so this step is redundant
and doing nothing

(cherry picked from commit db963111bab2d911961cc9185d348806cf796869)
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
