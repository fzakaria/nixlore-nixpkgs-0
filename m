From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ha-mcp: make updateScript ignore prereleases
Date: Tue, 21 Apr 2026 20:54:02 +0000
Message-ID: <512190.patch.c17d1cf3fa1d@nixpkgs.nixlore.dev>
In-Reply-To: <512190@nixpkgs.nixlore.dev>
References: <512190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512190/commits/c17d1cf3fa1d3e3f8f1dc6ef6fa71e4af20110f3
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-mcp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
index a70f3b510f09..95b838a89815 100644
--- a/pkgs/by-name/ha/ha-mcp/package.nix
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -39,7 +39,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+    extraArgs = [
+      "--version=stable"
+      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
   };
 
   pythonImportsCheck = [ "ha_mcp" ];
