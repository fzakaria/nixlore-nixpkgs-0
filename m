From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.zmq: propagate czmq dependency
Date: Tue, 02 Sep 2025 05:46:46 +0000
Message-ID: <439428.patch.856908f8ebb5@nixpkgs.nixlore.dev>
In-Reply-To: <439428@nixpkgs.nixlore.dev>
References: <439428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439428/commits/856908f8ebb51892da131a6786898a95e3c5dfe0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/zmq/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
index 003181044329..af8c78cb9938 100644
--- a/pkgs/development/ocaml-modules/zmq/default.nix
+++ b/pkgs/development/ocaml-modules/zmq/default.nix
@@ -15,10 +15,9 @@ buildDunePackage rec {
     hash = "sha256-tetCmVg27/WHZ+HMwKZVHCrHTzWAlKwkAjNDibB1+6g=";
   };
 
-  buildInputs = [
-    czmq
-    dune-configurator
-  ];
+  buildInputs = [ dune-configurator ];
+
+  propagatedBuildInputs = [ czmq ];
 
   meta = {
     description = "ZeroMQ bindings for OCaml";
