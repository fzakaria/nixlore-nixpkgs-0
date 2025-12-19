From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certgraph: move to tag without 404
Date: Fri, 19 Dec 2025 02:09:26 +0000
Message-ID: <472244.patch.35bbb919588c@nixpkgs.nixlore.dev>
In-Reply-To: <472244@nixpkgs.nixlore.dev>
References: <472244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472244/commits/35bbb919588c1f0e3f1c1df06466e2e4d5834836
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certgraph/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/certgraph/package.nix b/pkgs/by-name/ce/certgraph/package.nix
index ddf6ebe2b302..d14f5094c930 100644
--- a/pkgs/by-name/ce/certgraph/package.nix
+++ b/pkgs/by-name/ce/certgraph/package.nix
@@ -6,16 +6,18 @@
 
 buildGoModule rec {
   pname = "certgraph";
-  version = "20220513";
+  version = "20220513.20220514.0";
 
   src = fetchFromGitHub {
     owner = "lanrat";
     repo = "certgraph";
-    rev = version;
-    sha256 = "sha256-7tvPiJHZE9X7I79DFNF1ZAQiaAkrtrXiD2fY7AkbWMk=";
+    tag = "v${version}";
+    sha256 = "sha256-OQkPWImUPgn8kQ1Ong1D+0y/rUjHitsE4UPwMcrKbvc=";
   };
 
-  vendorHash = "sha256-ErTn7pUCtz6ip2kL8FCe+3Rhs876xtqto+z5nZqQ6cI=";
+  proxyVendor = true;
+
+  vendorHash = "sha256-l1tjBG9qXCtys6WIT7JysWQZjMje7lXmXmvyMrpNj9U=";
 
   meta = {
     description = "Intelligence tool to crawl the graph of certificate alternate names";
