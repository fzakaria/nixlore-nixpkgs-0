From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgit: 1.1.0 -> 2.0.0
Date: Tue, 29 Sep 2026 22:03:29 +0000
Message-ID: <568398.patch.e0482907e13a@nixpkgs.nixlore.dev>
In-Reply-To: <568398@nixpkgs.nixlore.dev>
References: <568398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568398/commits/e0482907e13a08e18be9a4ebe3d77eeaf3bfb1a5
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgit/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgit/package.nix b/pkgs/by-name/pg/pgit/package.nix
index 887594c7c7a5..5f9182849d88 100644
--- a/pkgs/by-name/pg/pgit/package.nix
+++ b/pkgs/by-name/pg/pgit/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgit";
-  version = "1.1.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "picosh";
     repo = "pgit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-81ZiaY973+mGnYbDX+6fhe9NTYjQhWsvdpW0v42pasw=";
+    hash = "sha256-W+vnlplSVV1oZYQ4Fw4gfm0c1CP3fj9tXmqUmk5EhrI=";
   };
 
   vendorHash = "sha256-in8GVcOlGsvmcbegJmYwvE0AVJhVJ83x1v3ymV0uTpg=";
@@ -32,8 +32,7 @@ buildGoModule (finalAttrs: {
         echo "Read me please" > README
         ${lib.getExe git} add README
         ${lib.getExe git} commit -m "First commit"
-        ${lib.getExe pgit} -desc "The description" -revs smoke -repo . -out ./public
-        grep "The description" ./public/index.html
+        ${lib.getExe pgit} -revs smoke -repo . -out ./public
         grep "First commit" ./public/logs/smoke/index.html
         grep "Read me please" ./public/tree/smoke/item/README.html
         touch $out
