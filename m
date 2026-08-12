From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] rPackages.buildRPackage: fix structuredAttrs support
Date: Wed, 12 Aug 2026 22:46:07 +0000
Message-ID: <552051.patch.f2a6351124cb@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/f2a6351124cba95292c61c4399a84e876e589935
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/r-modules/generic-builder.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index c337e3f5ab29..70521d3e22ee 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -91,8 +91,23 @@ stdenv.mkDerivation (
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out/library
-      $rCommand CMD INSTALL --built-timestamp='1970-01-01 00:00:00 UTC' ''${installFlags[@]} --configure-args="''${configureFlags[@]}" -l $out/library .
+
+      mkdir -p "$out/library"
+
+      # logic inside R CMD INSTALL essentially just expands `./configure $configureArgs` and runs it in a system shell
+      # so we need to escape configureFlags if we want to support things like spaces in arguments
+      local configureArgs=""
+      if ((''${#configureFlags[@]})); then
+        printf -v configureArgs '%q ' "''${configureFlags[@]}"
+      fi
+
+      $rCommand CMD INSTALL \
+        --library="$out/library" \
+        --built-timestamp='1970-01-01 00:00:00 UTC' \
+        --configure-args="$configureArgs" \
+        "''${installFlags[@]}" \
+        .
+
       runHook postInstall
     '';
 
