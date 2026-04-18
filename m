From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery: remove pytest-xdist as incomplete tests then hang pytestRemoveBytecode
Date: Sat, 18 Apr 2026 19:02:59 +0000
Message-ID: <511212.patch.3b3f29515a28@nixpkgs.nixlore.dev>
In-Reply-To: <511212@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212/commits/3b3f29515a2806b082300a9e9459e19021406062
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 2d76c8c237c3..5c41e1a4e529 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -154,9 +154,13 @@ buildPythonPackage (finalAttrs: {
     pytest-celery
     pytest-click
     pytest-timeout
-    pytest-xdist
     pytestCheckHook
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # Using `pytest-xdist` leads to incomplete tests which hang `pytestRemoveBytecode`
+    # under `sandbox=false` (the default on Darwin).
+    pytest-xdist
+  ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
