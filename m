From: "nbresler" <nbresler@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor: simplify macOS post-install script by using symlink instead of wrapper script
Date: Sat, 15 Nov 2025 03:37:58 +0000
Message-ID: <461806.patch.b1b4af0a28d6@nixpkgs.nixlore.dev>
In-Reply-To: <461806@nixpkgs.nixlore.dev>
References: <461806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461806/commits/b1b4af0a28d65eb248394cf05a1117818ccc6305
X-GitHub-Login: NoahBres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/apmplanner2/default.nix        | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
index 637c49de76d8..e2fb1937693d 100644
--- a/pkgs/applications/science/robotics/apmplanner2/default.nix
+++ b/pkgs/applications/science/robotics/apmplanner2/default.nix
@@ -101,16 +101,9 @@ mkDerivation rec {
 
   # Post-install fixup for macOS bundle
   postInstall = lib.optionalString stdenv.isDarwin ''
-        mkdir -p $out/Applications
-        cp -r release/apmplanner2.app $out/Applications/
-
-        # Create a wrapper script in bin for nix run
-        mkdir -p $out/bin
-        cat > $out/bin/apmplanner2 <<EOF
-    #!/bin/sh
-    exec "$out/Applications/apmplanner2.app/Contents/MacOS/apmplanner2" "\$@"
-    EOF
-        chmod +x $out/bin/apmplanner2
+    mkdir -p $out/{Applications,bin}
+    cp -r release/apmplanner2.app $out/Applications
+    ln -s $out/Applications/apmplanner2.app/Contents/MacOS/apmplanner2 $out/bin/apmplanner2
   '';
 
   # this ugly hack is necessary, as `bin/apmplanner2` needs the contents of `share/APMPlanner2` inside of `bin/`
