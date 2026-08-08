From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.cohttp-async: fix build on darwin
Date: Sat, 08 Aug 2026 20:31:54 +0000
Message-ID: <550596.patch.4d790b7f3fe5@nixpkgs.nixlore.dev>
In-Reply-To: <550596@nixpkgs.nixlore.dev>
References: <550596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550596/commits/4d790b7f3fe5d03638b4849d6cb0cf50b1156adc
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 7d37f69f503d..1afbbd09fdf4 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -51,6 +51,8 @@ buildDunePackage {
     ipaddr
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
   checkInputs = [
     ounit
