From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.starlette-compress: only use zstandard for Python < 3.14
Date: Thu, 08 Jan 2026 13:46:02 +0000
Message-ID: <478067.patch.5487d6059bc3@nixpkgs.nixlore.dev>
In-Reply-To: <478067@nixpkgs.nixlore.dev>
References: <478067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478067/commits/5487d6059bc3be2a8b677d9ae6538e51ca377238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette-compress/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
index 5a2badcf6781..14a08def9cb2 100644
--- a/pkgs/development/python-modules/starlette-compress/default.nix
+++ b/pkgs/development/python-modules/starlette-compress/default.nix
@@ -7,6 +7,7 @@
   brotli,
   brotlicffi,
   starlette,
+  pythonOlder,
   zstandard,
   pytestCheckHook,
   httpx,
@@ -30,6 +31,8 @@ buildPythonPackage rec {
   dependencies = [
     (if isPyPy then brotlicffi else brotli)
     starlette
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
     zstandard
   ];
 
