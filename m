From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] clapper-enhancers: expand pythonPath bash array for structuredAttrs
Date: Tue, 27 Jan 2026 11:09:11 +0000
Message-ID: <484355.patch.fb201bd33172@nixpkgs.nixlore.dev>
In-Reply-To: <484355@nixpkgs.nixlore.dev>
References: <484355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484355/commits/fb201bd3317236275fb67017dfe6ad38ac51638d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapper-enhancers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clapper-enhancers/package.nix b/pkgs/by-name/cl/clapper-enhancers/package.nix
index 96bba08885a2..3a3feb421334 100644
--- a/pkgs/by-name/cl/clapper-enhancers/package.nix
+++ b/pkgs/by-name/cl/clapper-enhancers/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out ''${pythonPath[*]}"
     for yt_plugin in $out/lib/clapper-enhancers/plugins/yt-dlp/*.py; do
       patchPythonScript $yt_plugin
     done
