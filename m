From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Test2Harness: not broken on Darwin anymore
Date: Fri, 21 Aug 2026 18:29:51 +0000
Message-ID: <555155.patch.568da1c64297@nixpkgs.nixlore.dev>
In-Reply-To: <555155@nixpkgs.nixlore.dev>
References: <555155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555155/commits/568da1c64297cd0b0935e5114a5b651d50fc77e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://metacpan.org/dist/Test2-Harness/changes, the issue
might have been fixed in 1.000109, 4 years ago. It works now.

(cherry picked from commit 4985404c5380e71300e8577b4bde813ddb965a70)
---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bd07d4b2df97..f0a2e666ff9d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33460,7 +33460,6 @@ with self;
         gpl1Plus
       ];
       mainProgram = "yath";
-      broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.Test2Harness.x86_64-darwin
     };
   };
 
