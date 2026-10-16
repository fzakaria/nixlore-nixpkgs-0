From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.django-mcp-server: mark broken
Date: Fri, 16 Oct 2026 22:08:14 +0000
Message-ID: <575004.patch.242d8b1f904b@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/242d8b1f904b172a04ee3b4ded7dfe16fc2dbcba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mcp-server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
index f1e6394629f4..10154a74ae9a 100644
--- a/pkgs/development/python-modules/django-mcp-server/default.nix
+++ b/pkgs/development/python-modules/django-mcp-server/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
   doCheck = false; # Needs to run both test server and client simultaneously
 
   meta = {
+    broken = lib.versionAtLeast mcp.version "2";
     description = "Django MCP Server implementation";
     homepage = "https://github.com/omarbenhamid/django-mcp-server";
     license = lib.licenses.mit;
