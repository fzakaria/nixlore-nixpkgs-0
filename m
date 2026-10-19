From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.niaarm: add pyprojectVersionPatchHook
Date: Mon, 19 Oct 2026 22:56:46 +0000
Message-ID: <576157.patch.4b967815f3b4@nixpkgs.nixlore.dev>
In-Reply-To: <576157@nixpkgs.nixlore.dev>
References: <576157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576157/commits/4b967815f3b46952805b95efab5817f11f5ccd50
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaarm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index 5078dc68dd5e..b9a34c0792ee 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   poetry-core,
+  pyprojectVersionPatchHook,
 
   # dependencies
   niapy,
@@ -39,7 +40,10 @@ buildPythonPackage (finalAttrs: {
     "scikit-learn"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [
+    poetry-core
+    pyprojectVersionPatchHook
+  ];
 
   dependencies = [
     niapy
