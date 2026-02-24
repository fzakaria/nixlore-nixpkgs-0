From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backblaze-b2: fix build by relaxing docutils dependency
Date: Tue, 24 Feb 2026 10:59:22 +0000
Message-ID: <493623.patch.fc4696c43e73@nixpkgs.nixlore.dev>
In-Reply-To: <493623@nixpkgs.nixlore.dev>
References: <493623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493623/commits/fc4696c43e73d0ce67646c5e37d96d209eb281e6
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backblaze-b2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 8d2ff950131f..71a1ac8ec7a7 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -44,7 +44,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
-  pythonRelaxDeps = [ "phx-class-registry" ];
+  pythonRelaxDeps = [
+    "docutils"
+    "phx-class-registry"
+  ];
 
   nativeCheckInputs = with python3Packages; [
     backoff
