From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maigret: fix darwin build
Date: Tue, 01 Dec 2026 12:02:02 +0000
Message-ID: <596078.patch.6fbd42e65169@nixpkgs.nixlore.dev>
In-Reply-To: <596078@nixpkgs.nixlore.dev>
References: <596078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596078/commits/6fbd42e65169ab0471f5cd96b52534b0b750745c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/maigret/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index ce2b9c3946cb..32ac0a211760 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -110,6 +110,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_asyncio_progressbar_executor"
   ];
 
+  # tests start local HTTP servers
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "maigret" ];
 
   meta = {
@@ -121,6 +124,5 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       fab
       thtrf
     ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
