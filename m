From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] rPackages.buildRPackage: enable __structuredAttrs
Date: Wed, 12 Aug 2026 22:46:00 +0000
Message-ID: <552051.patch.21bc93c9676a@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/21bc93c9676aff71b562127359ba98338c3d1773
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 08ba00443f95..c337e3f5ab29 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -14,6 +14,7 @@ attrs:
 stdenv.mkDerivation (
   finalAttrs:
   {
+    __structuredAttrs = true;
     strictDeps = true;
 
     name = "r-${attrs.name or "${attrs.pname}-${attrs.version}"}";
@@ -91,7 +92,7 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
       mkdir -p $out/library
-      $rCommand CMD INSTALL --built-timestamp='1970-01-01 00:00:00 UTC' $installFlags --configure-args="$configureFlags" -l $out/library .
+      $rCommand CMD INSTALL --built-timestamp='1970-01-01 00:00:00 UTC' ''${installFlags[@]} --configure-args="''${configureFlags[@]}" -l $out/library .
       runHook postInstall
     '';
 
