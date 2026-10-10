From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomgit-cli: 0.7.3 -> 0.7.4
Date: Sat, 10 Oct 2026 05:21:19 +0000
Message-ID: <572359.patch.8c2411a616e2@nixpkgs.nixlore.dev>
In-Reply-To: <572359@nixpkgs.nixlore.dev>
References: <572359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572359/commits/8c2411a616e2d02adf5a07d72a9ae2acb7095570
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the upstream executable rename to ag-cli in the build target, runtime wrapper and mainProgram.

The update bot already refreshed both hashes but failed to build the removed cmd/ag entrypoint.

https://atomgit.com/hust-open-atom-club/atomgit-cli/tags/v0.7.4

Assisted-by: oh my pi (gpt-6-luna)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index 3b3b10bba1a5..18690c5cc2f2 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -17,20 +17,20 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "atomgit-cli";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchgit {
     url = "https://atomgit.com/hust-open-atom-club/atomgit-cli.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Yvv65+tNO9JJ4aW0KGDbjYzXAEWp9QFzCrrYMwdSl8M=";
+    hash = "sha256-8Q/LvACc3qsPwhCCYrq0LU+ji39KhjZ90qkhGM/v6AQ=";
   };
 
-  vendorHash = "sha256-YuAY+CBO+YAMEfrJuUJ/EMnmR9pfRkL+qMhOr1LPKck=";
+  vendorHash = "sha256-2YBsLa+pX6+ZAf+kLh2I0FJdbggdC8TBUAOOcoJuhaQ=";
 
-  subPackages = [ "cmd/ag" ];
+  subPackages = [ "cmd/ag-cli" ];
 
   preCheck = ''
-    # Test all packages, not only cmd/ag.
+    # Test all packages, not only cmd/ag-cli.
     unset subPackages
   '';
 
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
   ];
 
   postFixup = ''
-    wrapProgram $out/bin/ag \
+    wrapProgram $out/bin/ag-cli \
       --prefix PATH : ${
         lib.makeBinPath ([ gitMinimal ] ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ])
       }
@@ -70,7 +70,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://atomgit.com/hust-open-atom-club/atomgit-cli";
     changelog = "https://atomgit.com/hust-open-atom-club/atomgit-cli/tags/v${finalAttrs.version}";
     license = lib.licenses.mulan-psl2;
-    mainProgram = "ag";
+    mainProgram = "ag-cli";
     maintainers = [ lib.maintainers.silicalet ];
   };
 })
