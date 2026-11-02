From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/55] freedv: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:34 +0000
Message-ID: <582104.patch.a88eb14f72f9@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/a88eb14f72f916911b5554546c01577f1642fba8
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index dbc229c4024e..3561084cd7e1 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -45,10 +45,9 @@ let
     owner = "xiph";
     repo = "opus";
     rev = "940d4e5af64351ca8ba8390df3f555484c567fbb";
+    nativeBuildInputs = [ cacert ];
     postFetch = ''
       cd $out
-      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-      export SSL_CERT_FILE=$NIX_SSL_CERT_FILE
       dnn/download_model.sh "4ed9445b96698bad25d852e912b41495ddfa30c8dbc8a55f9cde5826ed793453"
       substituteInPlace autogen.sh \
         --replace-fail 'dnn/download_model.sh "4ed9445b96698bad25d852e912b41495ddfa30c8dbc8a55f9cde5826ed793453"' ""
@@ -65,11 +64,12 @@ let
     owner = "xiph";
     repo = "rnnoise";
     rev = "70f1d256acd4b34a572f999a05c87bf00b67730d";
-    nativeBuildInputs = [ wget ];
+    nativeBuildInputs = [
+      cacert
+      wget
+    ];
     postFetch = ''
       cd $out
-      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-      export SSL_CERT_FILE=$NIX_SSL_CERT_FILE
       ./download_model.sh
       substituteInPlace autogen.sh \
         --replace-fail "./download_model.sh" ""
