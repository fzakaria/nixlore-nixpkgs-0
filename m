From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gstreamer: move CFLAGS_COMPILE into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:15:53 +0000
Message-ID: <502524.patch.899e95937e88@nixpkgs.nixlore.dev>
In-Reply-To: <502524@nixpkgs.nixlore.dev>
References: <502524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502524/commits/899e95937e88930edc18d0fd2bc17b41adc37f3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gstreamer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
index 3f23c9febad4..14bf90552b7f 100644
--- a/pkgs/development/ocaml-modules/gstreamer/default.nix
+++ b/pkgs/development/ocaml-modules/gstreamer/default.nix
@@ -27,7 +27,7 @@ buildDunePackage rec {
     gst_all_1.gst-plugins-base
   ];
 
-  CFLAGS_COMPILE = [
+  env.CFLAGS_COMPILE = toString [
     "-I${glib.dev}/include/glib-2.0"
     "-I${glib.out}/lib/glib-2.0/include"
     "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
