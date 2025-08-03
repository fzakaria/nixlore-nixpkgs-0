From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] upsies: expose 'runtimeDeps' as passthru
Date: Sun, 03 Aug 2025 21:04:49 +0000
Message-ID: <430760.patch.c1cc00c2c7e2@nixpkgs.nixlore.dev>
In-Reply-To: <430760@nixpkgs.nixlore.dev>
References: <430760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430760/commits/c1cc00c2c7e254bb56a9a27da3c21ce9ab0d5b39
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should make overrides easier, if someone ever needs to.
---
 pkgs/by-name/up/upsies/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index bcaf5ef11cad..9bdea09aefe8 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -93,6 +93,8 @@ python3Packages.buildPythonApplication rec {
   ];
 
   passthru = {
+    inherit runtimeDeps;
+
     updateScript = nix-update-script { };
   };
 
