From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] coqPackages.iris: add version guard
Date: Sun, 26 Apr 2026 10:56:47 +0000
Message-ID: <513668.patch.ac2ab1b6d06e@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/ac2ab1b6d06eec280afbab3bab09efec4395f656
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/iris/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
index 5ccc0f16a24a..97fbc51b60d8 100644
--- a/pkgs/development/coq-modules/iris/default.nix
+++ b/pkgs/development/coq-modules/iris/default.nix
@@ -54,9 +54,11 @@ let
       ];
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then coq.rocqPackages ? iris else lib.versionAtLeast version "4.5.0";
 in
 # this is just a wrapper for rocqPackages.iris for Rocq >= 9.0
-if coq.rocqPackages ? iris then
+if useRocqPackages then
   coq.rocqPackages.iris.override {
     inherit version stdpp;
     inherit (coq.rocqPackages) rocq-core;
