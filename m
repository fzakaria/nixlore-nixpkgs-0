From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] teleport: rename references to rdp library to `librdpclient.h`
Date: Mon, 08 Sep 2025 21:47:08 +0000
Message-ID: <441311.patch.f1982a4b8c29@nixpkgs.nixlore.dev>
In-Reply-To: <441311@nixpkgs.nixlore.dev>
References: <441311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441311/commits/f1982a4b8c299ddc94879e9c4efe3999b461bb32
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file was renamed upstream, so the patch and import have to be
updated respectively.

(cherry picked from commit b2570e4cb3b54f7408bf3898cafedf7d42776966)
---
 pkgs/build-support/teleport/default.nix     | 2 +-
 pkgs/build-support/teleport/rdpclient.patch | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index c44c320addee..afe2af40f91a 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -60,7 +60,7 @@ let
 
     postInstall = ''
       mkdir -p $out/include
-      cp ${finalAttrs.buildAndTestSubdir}/librdprs.h $out/include/
+      cp ${finalAttrs.buildAndTestSubdir}/librdpclient.h $out/include/
     '';
   });
 
diff --git a/pkgs/build-support/teleport/rdpclient.patch b/pkgs/build-support/teleport/rdpclient.patch
index 4f35cd184ab5..ad97288acec5 100644
--- a/pkgs/build-support/teleport/rdpclient.patch
+++ b/pkgs/build-support/teleport/rdpclient.patch
@@ -17,6 +17,6 @@ index 4357d7aa1..7e21a0076 100644
 +#cgo LDFLAGS: -L${SRCDIR}/../../../../../lib -lpthread -ldl -lm -lssl -lcrypto
 +#cgo linux LDFLAGS: -l:librdp_client.a
 +#cgo darwin LDFLAGS: -framework CoreFoundation -framework Security -lrdp_client
- #include <librdprs.h>
+ #include <librdpclient.h>
  */
  import "C"
