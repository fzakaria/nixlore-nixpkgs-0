From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ca-certs-nss: unvendor certdata.txt
Date: Wed, 21 Oct 2026 17:30:49 +0000
Message-ID: <576928.patch.0ac89f7962f2@nixpkgs.nixlore.dev>
In-Reply-To: <576928@nixpkgs.nixlore.dev>
References: <576928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576928/commits/0ac89f7962f258912d4cc1435cff6317ecfaa0f9
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ca-certs-nss/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 16ad34e2abe7..26834111e54d 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildDunePackage,
   fetchurl,
+  cacert,
   digestif,
   mirage-ptime,
   x509,
@@ -36,6 +37,10 @@ buildDunePackage (finalAttrs: {
     cmdliner
   ];
 
+  postPatch = ''
+    ln -sf "${cacert.src}" lib/certdata.txt
+  '';
+
   doCheck = true;
   checkInputs = [ alcotest ];
 
