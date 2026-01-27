From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] pluma: expand pythonPath bash array for structuredAttrs
Date: Tue, 27 Jan 2026 11:09:23 +0000
Message-ID: <484355.patch.976b7b1bc441@nixpkgs.nixlore.dev>
In-Reply-To: <484355@nixpkgs.nixlore.dev>
References: <484355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484355/commits/976b7b1bc441de69886567ebe76dada55d1ae2ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/pluma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/pluma/default.nix b/pkgs/desktops/mate/pluma/default.nix
index 337096fb279a..0bb30250b8ff 100644
--- a/pkgs/desktops/mate/pluma/default.nix
+++ b/pkgs/desktops/mate/pluma/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    buildPythonPath "$pythonPath"
+    buildPythonPath "''${pythonPath[*]}"
     patchPythonScript $out/lib/pluma/plugins/snippets/Snippet.py
   '';
 
