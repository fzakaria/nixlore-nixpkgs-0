From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] simplepkg: fix formatting per treefmt
Date: Sat, 22 Aug 2026 00:09:10 +0000
Message-ID: <555243.patch.bdfecf4d7b20@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/bdfecf4d7b20fe8caba69e483945f19e2ccd60a1
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index bbdf4491e67b..d44d22ffd49e 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -23,20 +23,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/fish/vendor_functions.d
-    cp pkg.fish $out/share/fish/vendor_functions.d/
-    cp pkg-import.fish $out/share/fish/vendor_functions.d/
+        runHook preInstall
+        mkdir -p $out/share/fish/vendor_functions.d
+        cp pkg.fish $out/share/fish/vendor_functions.d/
+        cp pkg-import.fish $out/share/fish/vendor_functions.d/
 
-    mkdir -p $out/bin
-    cat > $out/bin/pkg <<'INNEREOF'
-#!/usr/bin/env bash
-exec fish -c 'pkg $argv' -- "$@"
-INNEREOF
-    chmod +x $out/bin/pkg
-    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
+        mkdir -p $out/bin
+        cat > $out/bin/pkg <<'INNEREOF'
+    #!/usr/bin/env bash
+    exec fish -c 'pkg $argv' -- "$@"
+    INNEREOF
+        chmod +x $out/bin/pkg
+        wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
 
-    runHook postInstall
+        runHook postInstall
   '';
   propagatedBuildInputs = [
     nix
