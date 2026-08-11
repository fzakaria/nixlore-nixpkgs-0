From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Test2Harness: not broken on Darwin anymore
Date: Tue, 11 Aug 2026 12:42:15 +0000
Message-ID: <551478.patch.4985404c5380@nixpkgs.nixlore.dev>
In-Reply-To: <551478@nixpkgs.nixlore.dev>
References: <551478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551478/commits/4985404c5380e71300e8577b4bde813ddb965a70
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://metacpan.org/dist/Test2-Harness/changes, the issue
might have been fixed in 1.000109, 4 years ago. It works now.
---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 218e9132628f..f7cb04efd62d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33485,7 +33485,6 @@ with self;
         gpl1Plus
       ];
       mainProgram = "yath";
-      broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.Test2Harness.x86_64-darwin
     };
   };
 
