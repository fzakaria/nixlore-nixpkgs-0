From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.tls-eio: fix test on darwin
Date: Fri, 24 Oct 2025 11:54:40 +0000
Message-ID: <455216.patch.a3330d2d6c56@nixpkgs.nixlore.dev>
In-Reply-To: <455216@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216/commits/a3330d2d6c56cc18f68f961ffd543c0d0a887afa
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/eio.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
index ef32131a26b1..f04129b6d26b 100644
--- a/pkgs/development/ocaml-modules/tls/eio.nix
+++ b/pkgs/development/ocaml-modules/tls/eio.nix
@@ -17,6 +17,8 @@ buildDunePackage {
 
   minimalOCamlVersion = "5.0";
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
   nativeCheckInputs = [
     mdx.bin
