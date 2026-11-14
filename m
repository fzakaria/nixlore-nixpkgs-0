From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.semgrep: mark broken
Date: Sat, 14 Nov 2026 20:21:30 +0000
Message-ID: <588331.patch.1cf796947155@nixpkgs.nixlore.dev>
In-Reply-To: <588331@nixpkgs.nixlore.dev>
References: <588331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588331/commits/1cf7969471550b680eca15359ea2420e40c90284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 2425a3f22432..bcfcc2fc761c 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -203,6 +203,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = common.meta // {
+    broken = lib.versionAtLeast mcp.version "2";
     description = common.meta.description + " - cli";
     inherit (semgrep-core.meta) platforms;
     mainProgram = "semgrep";
