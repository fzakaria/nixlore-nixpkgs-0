From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lance-namespace: fix passthru test
Date: Fri, 09 Oct 2026 13:09:25 +0000
Message-ID: <572117.patch.f2bee2fd57a6@nixpkgs.nixlore.dev>
In-Reply-To: <572117@nixpkgs.nixlore.dev>
References: <572117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572117/commits/f2bee2fd57a6893cf5f1043f027f661df1367359
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage (finalAttrs: ...)` exposes the
`optional-dependencies` attribute under `finalAttrs.passthru`, not
`finalAttrs`.  Use the right attribute name in the passthru test to
fix the evaluation failure.
---
 pkgs/development/python-modules/lance-namespace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lance-namespace/default.nix b/pkgs/development/python-modules/lance-namespace/default.nix
index 27e3bbaea797..2fd45db0434d 100644
--- a/pkgs/development/python-modules/lance-namespace/default.nix
+++ b/pkgs/development/python-modules/lance-namespace/default.nix
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     pylance
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues finalAttrs.optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # Tests require pylance, which is a circular dependency
   doCheck = false;
