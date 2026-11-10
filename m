From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamlPackages.ppx_windtrap: patch up windtrap call
Date: Tue, 10 Nov 2026 14:36:33 +0000
Message-ID: <586157.patch.ad3207de0edf@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/ad3207de0edfff57bb4adde78f47f6e4af11cfb2
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen3.8-27B
---
 pkgs/development/ocaml-modules/windtrap/ppx.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/ocaml-modules/windtrap/ppx.nix b/pkgs/development/ocaml-modules/windtrap/ppx.nix
index 667eddf4c82c..657bfb8a7111 100644
--- a/pkgs/development/ocaml-modules/windtrap/ppx.nix
+++ b/pkgs/development/ocaml-modules/windtrap/ppx.nix
@@ -1,5 +1,6 @@
 {
   buildDunePackage,
+  ocaml,
   windtrap,
   ppxlib,
 }:
@@ -15,6 +16,17 @@ buildDunePackage {
     ppxlib
   ];
 
+  nativeCheckInputs = [ windtrap ];
+
+  # Nixpkgs+buildDunePackage puts *.cmi files in site-lib of windtrap’s dev
+  # output. We need to rewrite its location to be picked up for compilation to
+  # do the golden asserts.
+  postPatch = ''
+    substituteInPlace test/conformance/corpus/example/dune \
+      --replace-fail '%{ocaml_where}/../windtrap' \
+        "${windtrap.dev}/lib/ocaml/${ocaml.version}/site-lib/windtrap"
+  '';
+
   doCheck = true;
 
   # skip “collapse_home” tests, because $HOME ≠ getpwuid in the sandbox
