From: "wishfort36" <42300264+wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rivalcfg: Place the udev rules where the package expects them
Date: Mon, 14 Sep 2026 19:14:53 +0000
Message-ID: <563299.patch.27c5a0b299d0@nixpkgs.nixlore.dev>
In-Reply-To: <563299@nixpkgs.nixlore.dev>
References: <563299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563299/commits/27c5a0b299d0219236e80b803c63b472b57f1d5d
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rivalcfg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index c9d3c7357b94..8f22897887d8 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -31,11 +31,11 @@ python3Packages.buildPythonPackage rec {
 
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
-    tmpl_udev="$out/lib/udev/rules.d/99-rivalcfg.rules"
+    tmpl_udev="$out/lib/udev/rules.d/99-steelseries-rival.rules"
     tmpudev="''${tmpl_udev}.in"
     finaludev="$tmpl_udev"
     "$out/bin/rivalcfg" --print-udev > "$tmpudev"
-    substitute "$tmpudev" "$out/lib/udev/rules.d/99-rivalcfg.rules" \
+    substitute "$tmpudev" "$out/lib/udev/rules.d/99-steelseries-rival.rules" \
       --replace-fail MODE=\"0666\" "MODE=\"0664\", GROUP=\"input\""
     rm "$tmpudev"
   '';
