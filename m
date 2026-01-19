From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vampire: remove unneeded extra installPhase
Date: Mon, 19 Jan 2026 12:12:55 +0000
Message-ID: <481619.patch.093b9087dc73@nixpkgs.nixlore.dev>
In-Reply-To: <481619@nixpkgs.nixlore.dev>
References: <481619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481619/commits/093b9087dc73f875188e15a7049005444ae9b5a7
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vampire now properly specifies the install directive through cmake so
the special installPhase is no longer needed
---
 pkgs/by-name/va/vampire/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
index 765128f4bc7a..bd7f48dd99c6 100644
--- a/pkgs/by-name/va/vampire/package.nix
+++ b/pkgs/by-name/va/vampire/package.nix
@@ -42,20 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf z3
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    # some versions place the binary at ./ while others at bin/
-    if test -n "$(find . -maxdepth 1 -name 'vampire*' -print -quit)"
-    then
-      install -m0755 -D vampire* $out/bin/vampire
-    else
-      install -m0755 -D bin/vampire* $out/bin/vampire
-    fi
-
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://vprover.github.io/";
     description = "Vampire Theorem Prover";
