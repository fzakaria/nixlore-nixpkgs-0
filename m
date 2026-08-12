From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] rPackages: properly handle passed buildInputs
Date: Wed, 12 Aug 2026 22:46:22 +0000
Message-ID: <552051.patch.8ade1f069ea8@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/8ade1f069ea8edf31e8883ed946bc02f5b25044f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index f2996454af47..24dccc07eb32 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -28,9 +28,12 @@ stdenv.mkDerivation (
         util-linux
         xvfb-run
       ];
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-      libintl
-    ];
+
+    buildInputs =
+      (attrs.buildInputs or [ ])
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        libintl
+      ];
 
     enableParallelBuilding = true;
 
@@ -115,6 +118,7 @@ stdenv.mkDerivation (
     # if not listed, the passed value will override the default value
     "name"
     "nativeBuildInputs"
+    "buildInputs"
     "env"
     "installFlags"
     "postFixup"
