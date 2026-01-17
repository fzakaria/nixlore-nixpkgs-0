From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kando: 2.1.2 -> 2.3.0
Date: Sat, 17 Jan 2026 16:13:48 +0000
Message-ID: <481076.patch.8f26f0b85b2d@nixpkgs.nixlore.dev>
In-Reply-To: <481076@nixpkgs.nixlore.dev>
References: <481076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481076/commits/8f26f0b85b2d378fb930866a7d38502409fff804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kando/add-deep-link-note.patch | 12 ++++++++++++
 pkgs/by-name/ka/kando/package.nix              | 11 ++++++++---
 2 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ka/kando/add-deep-link-note.patch

diff --git a/pkgs/by-name/ka/kando/add-deep-link-note.patch b/pkgs/by-name/ka/kando/add-deep-link-note.patch
new file mode 100644
index 000000000000..4ace5ae7e048
--- /dev/null
+++ b/pkgs/by-name/ka/kando/add-deep-link-note.patch
@@ -0,0 +1,12 @@
+diff --git a/src/main/index.ts b/src/main/index.ts
+index ad541ba..7879fdb 100644
+--- a/src/main/index.ts
++++ b/src/main/index.ts
+@@ -122,6 +122,7 @@ try {
+ 
+   if (!deepLinkSupport) {
+     console.error('Failed to register kando:// protocol. Deep links will not work.');
++    console.log("Note for nixpkgs: If you're using NixOS or home-manager on Linux, it should still work.")
+   }
+ 
+   // Choose the backend to use. We quit the app if no backend is found.
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 333d90f3fa09..174db70af83c 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -26,16 +26,20 @@ let
 in
 buildNpmPackage.override { inherit nodejs; } rec {
   pname = "kando";
-  version = "2.1.2";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "kando-menu";
     repo = "kando";
     tag = "v${version}";
-    hash = "sha256-x+emk0N5AL5Nfk9d1+RehdLoEvqVe5DafZL1WRPFdrc=";
+    hash = "sha256-eCR+CL3EMV3eLXzpzKFGuec3YBWDnFjNyTEHpG51PLQ=";
   };
 
-  npmDepsHash = "sha256-zbPrQpm2IgIMqGvMzj6fzEV/lV/FszfU3fnFx3kPHr4=";
+  patches = [
+    ./add-deep-link-note.patch
+  ];
+
+  npmDepsHash = "sha256-VsWmM+CSAv3yFVelFNb3kUAeh4t+k04NFXVRz4AwFkI=";
 
   npmFlags = [ "--ignore-scripts" ];
 
@@ -130,6 +134,7 @@ buildNpmPackage.override { inherit nodejs; } rec {
       genericName = "Pie Menu";
       comment = "The Cross-Platform Pie Menu";
       categories = [ "Utility" ];
+      mimeTypes = [ "x-scheme-handler/kando" ];
     })
   ];
 
