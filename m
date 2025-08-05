From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiddit: avoid conflicts between different python version.
Date: Tue, 05 Aug 2025 16:57:18 +0000
Message-ID: <431221.patch.2e17dc7815f5@nixpkgs.nixlore.dev>
In-Reply-To: <431221@nixpkgs.nixlore.dev>
References: <431221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431221/commits/2e17dc7815f5b2e07a39654b0c1d34152fa8e980
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it is used in a context where both python2 and python3
are available, this avoids conflicts.
---
 pkgs/by-name/ti/tiddit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
index 18dd004dd0c8..97851f95bd49 100644
--- a/pkgs/by-name/ti/tiddit/package.nix
+++ b/pkgs/by-name/ti/tiddit/package.nix
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication rec {
         ropebwt2
       ]
     }"
+    "--set PYTHONPATH $PYTHONPATH"
   ];
 
   meta = {
