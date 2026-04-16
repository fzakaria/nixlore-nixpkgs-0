From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-ng.ocamlPackages_4_14.ocaml: fix ARM64 bug
Date: Thu, 16 Apr 2026 13:40:17 +0000
Message-ID: <510594.patch.7e6a9f58a3a4@nixpkgs.nixlore.dev>
In-Reply-To: <510594@nixpkgs.nixlore.dev>
References: <510594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510594/commits/7e6a9f58a3a40541aa6c7ad8e8c841937d0903bd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.14.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/ocaml/4.14.nix b/pkgs/development/compilers/ocaml/4.14.nix
index ff658b382de3..2f8e06691eb3 100644
--- a/pkgs/development/compilers/ocaml/4.14.nix
+++ b/pkgs/development/compilers/ocaml/4.14.nix
@@ -3,4 +3,11 @@ import ./generic.nix {
   minor_version = "14";
   patch_version = "3";
   sha256 = "sha256-pdWDuPurnqe/bPly75w45/7ay/9tt6NOMQURXTQ+sGk=";
+
+  patches = [
+    {
+      url = "https://github.com/ocaml/ocaml/commit/929f9aa7c00b45acf2d42f3f127b4ee28f926407.patch";
+      hash = "sha256-zeYT+JM71aUcl0sOG2ByjMpp3JPs7kDJ6BKcrZjzoDM=";
+    }
+  ];
 }
