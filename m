From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: enable structuredAttrs for backend
Date: Sun, 01 Nov 2026 13:05:15 +0000
Message-ID: <581745.patch.b004fedcea36@nixpkgs.nixlore.dev>
In-Reply-To: <581745@nixpkgs.nixlore.dev>
References: <581745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581745/commits/b004fedcea36d0406fc53a69e750491f73a659cc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 74fe9099ef77..77df2f61cbd4 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -29,6 +29,8 @@ buildGoModule {
   inherit src version;
   pname = "photoprism-backend";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -53,10 +55,12 @@ buildGoModule {
 
   subPackages = [ "cmd/photoprism" ];
 
-  # https://github.com/mattn/go-sqlite3/issues/822
-  CGO_CFLAGS = "-Wno-return-local-addr -I${libtensorflow}/include";
+  env = {
+    # https://github.com/mattn/go-sqlite3/issues/822
+    CGO_CFLAGS = "-Wno-return-local-addr -I${libtensorflow}/include";
 
-  CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
+    CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
+  };
 
   passthru.updateScript = nix-update-script { };
 
