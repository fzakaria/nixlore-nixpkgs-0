From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sm64baserom: use passthru
Date: Mon, 09 Mar 2026 20:38:05 +0000
Message-ID: <498346.patch.29251aadd7a4@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/29251aadd7a4ad3ea47e8bee844a25d69374d640
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64baserom/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/sm64baserom/package.nix b/pkgs/by-name/sm/sm64baserom/package.nix
index ad886cfdb73a..c0b7cf48cd37 100644
--- a/pkgs/by-name/sm/sm64baserom/package.nix
+++ b/pkgs/by-name/sm/sm64baserom/package.nix
@@ -28,12 +28,10 @@ let
       }
       .${region};
   };
-  result = runCommand "baserom-${region}-safety-dir" { } ''
+  result = runCommand "baserom-${region}-safety-dir" { passthru = { inherit romPath; }; } ''
     mkdir $out
     ln -s ${file} $out/${file.name}
   '';
+  romPath = "${result.outPath}/${file.name}";
 in
 result
-// {
-  romPath = "${result.outPath}/${file.name}";
-}
