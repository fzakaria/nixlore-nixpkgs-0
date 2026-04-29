From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upsies: 2026.01.26 -> 2026.04.06
Date: Wed, 29 Apr 2026 08:43:35 +0000
Message-ID: <514683.patch.682be6aeef57@nixpkgs.nixlore.dev>
In-Reply-To: <514683@nixpkgs.nixlore.dev>
References: <514683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514683/commits/682be6aeef5754d062861a6d674781de1c39e665
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to latest version. Unfortunately still requires a patch as the
latest released version did have requirements on an older async-lru
version for reasons that have now been fixed in async-lru.
---
 pkgs/by-name/up/upsies/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 7fbb97301e17..e4f25d8d166a 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -18,17 +18,22 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "upsies";
-  version = "2026.01.26";
+  version = "2026.04.06";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "upsies";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gsWIyyUkpdUQjwZJXcevMLG0T1fgJj7brbVHfcks31w=";
+    hash = "sha256-3NnxsdI0WvXiWLEN1V+INKUYLD4K8eKINjVMhVSJqAs=";
   };
 
   patches = [
+    (fetchpatch {
+      name = "allow-newer-async-lru.patch";
+      url = "https://codeberg.org/plotski/upsies/commit/86e4961977451f78348aa9807f8a73bda8fa4c48.patch";
+      sha256 = "sha256-WHhsWCQkkCLBByoGnxw127c/grbjkLDsenytchFUweI=";
+    })
     (fetchpatch {
       name = "use-pytest-timeout.patch";
       url = "https://codeberg.org/plotski/upsies/commit/db6b564f8575c913a6fbabb61d5326a073c9b52c.patch";
