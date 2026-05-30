From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimmm: 0.4.0 -> 0.5.0
Date: Sat, 30 May 2026 16:03:28 +0000
Message-ID: <526015.patch.c274bda53f16@nixpkgs.nixlore.dev>
In-Reply-To: <526015@nixpkgs.nixlore.dev>
References: <526015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526015/commits/c274bda53f168e68ddd36eb7335671e1e4f3d269
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimmm/lock.json   | 12 ++++++++++++
 pkgs/by-name/ni/nimmm/package.nix |  5 ++---
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nimmm/lock.json b/pkgs/by-name/ni/nimmm/lock.json
index f21abc4d2954..8b8025308375 100644
--- a/pkgs/by-name/ni/nimmm/lock.json
+++ b/pkgs/by-name/ni/nimmm/lock.json
@@ -35,6 +35,18 @@
       "sha256": "06b9ylqbjcxgm9mjfzljbi8gr9sbajykcqpcxgyqymynqyhxmqjn",
       "srcDir": "src",
       "url": "https://github.com/shoyu777/wcwidth-nim/archive/86f8db1a883f6a64e590a56aed81e788389b7196.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "tinyre"
+      ],
+      "path": "/nix/store/w556rbsnv2fxb229av2iq180ri9x0d9j-source",
+      "ref": "1.6.0",
+      "rev": "77469f58916369bc3863194cabb05238577fb257",
+      "sha256": "18wjz5yqzr1dz6286p2w02fk2xjr54l477g90bz4pskjcqrqnjbv",
+      "srcDir": "",
+      "url": "https://github.com/khchen/tinyre/archive/77469f58916369bc3863194cabb05238577fb257.tar.gz"
     }
   ]
 }
diff --git a/pkgs/by-name/ni/nimmm/package.nix b/pkgs/by-name/ni/nimmm/package.nix
index 3a5dcb628108..f1e261d043c7 100644
--- a/pkgs/by-name/ni/nimmm/package.nix
+++ b/pkgs/by-name/ni/nimmm/package.nix
@@ -8,20 +8,19 @@
 
 buildNimPackage (finalAttrs: {
   pname = "nimmm";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "joachimschmidt557";
     repo = "nimmm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yq91rQlX6bfYHHw72+8m53PCD7hViLe56jAwPTeBBcg=";
+    hash = "sha256-NK2OH5eAlcityUdz9p95Y7iNOX39ed0Krdns1+2NKLU=";
   };
 
   lockFile = ./lock.json;
 
   buildInputs = [
     termbox
-    pcre
   ];
 
   meta = {
