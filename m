From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] coqPackages.hierarchy-builder: add version guard
Date: Sun, 26 Apr 2026 10:56:46 +0000
Message-ID: <513668.patch.2a339c50aeb7@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/2a339c50aeb716e865471872a5714f7906a186e4
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/hierarchy-builder/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index b91e8d192f40..965ec5e61079 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -72,9 +72,14 @@ let
       propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
     }
   );
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? hierarchy-builder
+    else
+      lib.versionAtLeast version "1.9.1";
 in
 # this is just a wrapper for rocqPackages.hierarchy-builder for Rocq >= 9.0
-if coq.rocqPackages ? hierarchy-builder then
+if useRocqPackages then
   coq.rocqPackages.hierarchy-builder.override {
     inherit version;
     inherit (coq.rocqPackages) rocq-core;
