From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.CertiRocq: fix wasmcert dependency version
Date: Tue, 13 Oct 2026 11:09:34 +0000
Message-ID: <573561.patch.626dc3491686@nixpkgs.nixlore.dev>
In-Reply-To: <573561@nixpkgs.nixlore.dev>
References: <573561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573561/commits/626dc349168698d87dc9640a1d0f716874720283
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pierre Roux <pierre.roux@onera.fr>
---
 pkgs/development/rocq-modules/wasmcert/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 1fdb6666b239..505720ee17eb 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -30,7 +30,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "9.0" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1")
+        (case (lib.versions.range "9.2" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1") # wasmcert 2.2.1 also supports Rocq 9.1 but would break CertiRocq
         (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
