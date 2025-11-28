From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwuzla: fix by using CaDiCaL 2.1.3
Date: Fri, 28 Nov 2025 18:56:57 +0000
Message-ID: <466024.patch.c3da5d561308@nixpkgs.nixlore.dev>
In-Reply-To: <466024@nixpkgs.nixlore.dev>
References: <466024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466024/commits/c3da5d561308cf1ed9840e656da4666f8868435c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitwuzla: fix by using CaDiCaL 2.1.3
(cherry picked from commit 709333cd2e4245c6ed2c46b06bf03317eaab4cd1)
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff48690063c9..a7304554adee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13545,6 +13545,10 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
 
+  bitwuzla = callPackage ../by-name/bi/bitwuzla/package.nix {
+    cadical = cadical.override { version = "2.1.3"; };
+  };
+
   inherit
     (callPackage ./rocq-packages.nix {
       inherit (ocaml-ng)
