From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] ocamlPackages.camlzip: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:41 +0000
Message-ID: <448555.patch.974402a97e08@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/974402a97e08e6888a71ad5c3cbb82fa16ec1e9b
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlzip/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/camlzip/default.nix b/pkgs/development/ocaml-modules/camlzip/default.nix
index f8e59ab0e9af..89913be9f02e 100644
--- a/pkgs/development/ocaml-modules/camlzip/default.nix
+++ b/pkgs/development/ocaml-modules/camlzip/default.nix
@@ -90,7 +90,10 @@ stdenv.mkDerivation {
       ZIP and GZIP format, as well as to Java JAR files.  It provides functions
       for reading from and writing to compressed files in these formats.
     '';
-    license = "LGPL+linking exceptions";
+    license = with lib.licenses; [
+      lgpl21Plus
+      ocamlLgplLinkingException
+    ];
     inherit (ocaml.meta) platforms;
     maintainers = with maintainers; [ maggesi ];
   };
