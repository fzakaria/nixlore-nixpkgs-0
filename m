From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixVersions.nix_2_33: fetch patch to fix build with glibc 2.42
Date: Mon, 19 Jan 2026 00:18:45 +0000
Message-ID: <481478.patch.3db033dd7ee2@nixpkgs.nixlore.dev>
In-Reply-To: <481478@nixpkgs.nixlore.dev>
References: <481478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481478/commits/3db033dd7ee230a5d440ad6fa0fafbc55f212bbd
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a missing include on newer glibc 2.42 that is currently in
staging-next. See https://github.com/NixOS/nix/pull/15011.
---
 pkgs/tools/package-management/nix/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 38b3180cbd4c..0228748f724e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -216,7 +216,16 @@ lib.makeExtensible (
             hash = "sha256-TVKn52SoKq8mMyW/x3NPPskGVurFdnGGV0DGvnL0gak=";
           };
         }).appendPatches
-          patches_common;
+          (
+            patches_common
+            ++ [
+              (fetchpatch2 {
+                name = "nix-2.33-15012-missing-include-glibc-2.42.patch";
+                url = "https://github.com/NixOS/nix/commit/c0c13d73233c740b7d278c71b161da7b16217564.patch?full_index=1";
+                hash = "sha256-iRMg36UMs5WmUfNxz4zoZq6mM3dwo2NiR8s1cM/uooU=";
+              })
+            ]
+          );
 
       nix_2_33 = addTests "nix_2_33" self.nixComponents_2_33.nix-everything;
 
