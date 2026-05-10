From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] stdenv.mkDerivation: check meta.mainProgram from original meta
Date: Sun, 10 May 2026 18:29:01 +0000
Message-ID: <518790.patch.fde4f1c5a058@nixpkgs.nixlore.dev>
In-Reply-To: <518790@nixpkgs.nixlore.dev>
References: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790/commits/fde4f1c5a0583e00bee4a91efb675deb9d74785d
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We define a meta variable in the same let block as the result of
the `commonMeta` call. Avoiding evaluating the result of that call
until we need to is preferable.
---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index eaa2ca0d6afc..54282e05df77 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -866,7 +866,8 @@ let
       );
 
     let
-      env' = if meta ? mainProgram then env // { NIX_MAIN_PROGRAM = meta.mainProgram; } else env;
+      env' =
+        if attrs ? meta.mainProgram then env // { NIX_MAIN_PROGRAM = attrs.meta.mainProgram; } else env;
 
       derivationArg = makeDerivationArgument (
         removeAttrs attrs [
