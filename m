From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxStable: apply patches for gcc 16 in rtmp module
Date: Fri, 24 Jul 2026 22:27:11 +0000
Message-ID: <545419.patch.69b641559c3a@nixpkgs.nixlore.dev>
In-Reply-To: <545419@nixpkgs.nixlore.dev>
References: <545419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545419/commits/69b641559c3ab80d9392c40775e143236cdb7802
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rtmp module has some unused variables which are detected by GCC 16's
improved unused variable analysis. Since nginx builds with -Werror, this
causes build failures. Accordingly, we fetch the commits that were made
upstream (but not yet released) to fix these issues.
---
 pkgs/servers/http/nginx/modules.nix | 30 +++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 7bb9cf8f80a7..5965512283cd 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   fetchFromGitLab,
   fetchhg,
+  fetchpatch,
   runCommand,
   stdenv,
 
@@ -657,12 +658,29 @@ let
 
     rtmp = {
       name = "rtmp";
-      src = fetchFromGitHub {
-        name = "rtmp";
-        owner = "arut";
-        repo = "nginx-rtmp-module";
-        rev = "v1.2.2";
-        sha256 = "0y45bswk213yhkc2v1xca2rnsxrhx8v6azxz9pvi71vvxcggqv6h";
+      src = applyPatches {
+        src = fetchFromGitHub {
+          name = "rtmp";
+          owner = "arut";
+          repo = "nginx-rtmp-module";
+          rev = "v1.2.2";
+          sha256 = "0y45bswk213yhkc2v1xca2rnsxrhx8v6azxz9pvi71vvxcggqv6h";
+        };
+
+        patches = [
+          # GCC 16's improved unused variable analysis detects some unused
+          # variables which were fixed upstream but not released.
+          (fetchpatch {
+            name = "remove-unused-variables-ngx-rtmp-handler.patch";
+            url = "https://github.com/arut/nginx-rtmp-module/commit/6c7719d0ba32e00b563ec70bd43dad11960fa9c4.patch";
+            hash = "sha256-c2hSp4CamBYMwkU9EOUSnfXvCYVOIxm1WzMR/M7Ojcc=";
+          })
+          (fetchpatch {
+            name = "remove-unused-variables-ngx-rtmp-eval.patch";
+            url = "https://github.com/arut/nginx-rtmp-module/commit/c56fd73def3eb407155ecebc28af84ea83dc99e5.patch";
+            hash = "sha256-APXdEsRp3SSUKM9ud8tbZEPsfOe/055TRD7FFHE2k9w=";
+          })
+        ];
       };
 
       meta = {
