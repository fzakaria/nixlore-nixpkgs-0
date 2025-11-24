From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.wasm_of_ocaml-compiler: don't strip
Date: Mon, 24 Nov 2025 14:15:30 +0000
Message-ID: <464593.patch.2444c6e2b4a0@nixpkgs.nixlore.dev>
In-Reply-To: <464593@nixpkgs.nixlore.dev>
References: <464593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464593/commits/2444c6e2b4a039e1fbc2c8a5d3e698ab33c17fbd
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
index 3f8463a665ac..ec2a9b7f369a 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
@@ -33,6 +33,8 @@ buildDunePackage {
     yojson
   ];
 
+  dontStrip = true;
+
   meta = js_of_ocaml-compiler.meta // {
     description = "Compiler from OCaml bytecode to WebAssembly";
     mainProgram = "wasm_of_ocaml";
