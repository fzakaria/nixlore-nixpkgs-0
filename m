From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ha-mcp: fix fastmcp usage
Date: Sat, 24 Oct 2026 22:05:30 +0000
Message-ID: <578535.patch.4c86e4922b19@nixpkgs.nixlore.dev>
In-Reply-To: <578535@nixpkgs.nixlore.dev>
References: <578535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578535/commits/4c86e4922b193c31245f40d0293c99a11cc56c20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-mcp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
index 4bae11b3b6f4..f96f11e6786d 100644
--- a/pkgs/by-name/ha/ha-mcp/package.nix
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -1 +1,10 @@
-{ python3Packages }: with python3Packages; toPythonApplication ha-mcp
+{ python3Packages }:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.ha-mcp
