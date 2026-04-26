From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] coqPackages.stdpp: add version guard
Date: Sun, 26 Apr 2026 10:56:54 +0000
Message-ID: <513668.patch.e4158301a8d4@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/e4158301a8d4bed03019bc0bb2d06f739940e107
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/stdpp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
index c26e06a24d58..76d8b7df7d1c 100644
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ b/pkgs/development/coq-modules/stdpp/default.nix
@@ -54,9 +54,11 @@ let
       ];
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then coq.rocqPackages ? stdpp else lib.versionAtLeast version "1.13.0";
 in
 # this is just a wrapper for rocqPackages.stdpp for Rocq >= 9.0
-if coq.rocqPackages ? stdpp then
+if useRocqPackages then
   coq.rocqPackages.stdpp.override {
     inherit version stdlib;
     inherit (coq.rocqPackages) rocq-core;
