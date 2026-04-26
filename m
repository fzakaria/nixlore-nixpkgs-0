From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] coqPackages.coq-elpi: add version guard
Date: Sun, 26 Apr 2026 10:56:53 +0000
Message-ID: <513668.patch.fcb1ca822759@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/fcb1ca8227597b5634e3691f2db955babd7fb9a1
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-elpi/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index b0134851418b..dac64d7f952f 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -153,9 +153,14 @@ let
         '';
       }
   );
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? rocq-elpi
+    else
+      lib.versionAtLeast version "2.5.2";
 in
 # this is just a wrapper for rocqPackages.stdlib for Rocq >= 9.0
-if coq.rocqPackages ? rocq-elpi then
+if useRocqPackages then
   coq.rocqPackages.rocq-elpi.override {
     inherit version elpi-version;
     inherit (coq.rocqPackages) rocq-core;
