From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] hplip: expand pythonPath bash array for structuredAttrs
Date: Tue, 27 Jan 2026 11:09:13 +0000
Message-ID: <484355.patch.4ed2f7d4089f@nixpkgs.nixlore.dev>
In-Reply-To: <484355@nixpkgs.nixlore.dev>
References: <484355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484355/commits/4ed2f7d4089f436cdf70f187515d421e2da38986
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hplip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index f0e1896d2db6..d4e4f9f48528 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -306,7 +306,7 @@ python3Packages.buildPythonApplication {
   dontWrapGApps = true;
   dontWrapQtApps = true;
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out ''${pythonPath[*]}"
 
     for bin in $out/bin/*; do
       py=$(readlink -m $bin)
