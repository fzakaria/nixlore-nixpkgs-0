From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] simplepkg: enable strictDeps and __structuredAttrs, add bin/pkg wrapper for bash/zsh
Date: Sat, 22 Aug 2026 00:09:09 +0000
Message-ID: <555243.patch.1d2c1d1c06b6@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/1d2c1d1c06b64850a032c1321a32e328286bc0f8
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index 905af001549f..bbdf4491e67b 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -17,6 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-eYQ7szXFhI8azEz86OL3OjkLbdHtZgADRuZ1A+Gu6/E=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
   dontBuild = true;
   dontConfigure = true;
   nativeBuildInputs = [ makeWrapper ];
@@ -27,10 +29,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp pkg-import.fish $out/share/fish/vendor_functions.d/
 
     mkdir -p $out/bin
-    cat > $out/bin/pkg <<'EOF'
+    cat > $out/bin/pkg <<'INNEREOF'
 #!/usr/bin/env bash
 exec fish -c 'pkg $argv' -- "$@"
-EOF
+INNEREOF
     chmod +x $out/bin/pkg
     wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
 
