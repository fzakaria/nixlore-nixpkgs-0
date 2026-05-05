From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/93] bazarr: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:15 +0000
Message-ID: <516961.patch.817a9e9475c2@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/817a9e9475c2a2eb2c5a224ad2d51fd3fbf4227b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazarr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index f029fa8f1453..f43208c77658 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -44,15 +44,15 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out"/{bin,share/${pname}}
-    cp -r * "$out/share/${pname}"
+    mkdir -p "$out"/{bin,share/bazarr}
+    cp -r * "$out/share/bazarr"
 
     # Add missing shebang and execute perms so that patchShebangs can do its
     # thing.
-    sed -i "1i #!/usr/bin/env python3" "$out/share/${pname}/bazarr.py"
-    chmod +x "$out/share/${pname}/bazarr.py"
+    sed -i "1i #!/usr/bin/env python3" "$out/share/bazarr/bazarr.py"
+    chmod +x "$out/share/bazarr/bazarr.py"
 
-    makeWrapper "$out/share/${pname}/bazarr.py" \
+    makeWrapper "$out/share/bazarr/bazarr.py" \
         "$out/bin/bazarr" \
         --suffix PATH : ${lib.makeBinPath runtimeProgDeps}
 
