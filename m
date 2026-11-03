From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cross-web: fix test failure
Date: Tue, 03 Nov 2026 09:33:56 +0000
Message-ID: <582606.patch.cd9d6f204eb4@nixpkgs.nixlore.dev>
In-Reply-To: <582606@nixpkgs.nixlore.dev>
References: <582606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582606/commits/cd9d6f204eb404b9d400cbfdb76c8802289cd7ef
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: cross-web is several versions ahead on unstable
---
 pkgs/development/python-modules/cross-web/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
index 738faa760522..4aff84da351b 100644
--- a/pkgs/development/python-modules/cross-web/default.nix
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -75,6 +75,12 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
+  pytestFlags = [
+    # Fixes:
+    #   DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [
     "cross_web"
   ];
