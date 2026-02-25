From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] backblaze-b2: relax docutils dependency
Date: Wed, 25 Feb 2026 22:07:38 +0000
Message-ID: <494165.patch.b8e06a901b85@nixpkgs.nixlore.dev>
In-Reply-To: <494165@nixpkgs.nixlore.dev>
References: <494165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494165/commits/b8e06a901b8537157c937d80a120951c8de2b85f
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins docutils<0.22 but nixpkgs ships 0.22.4.
---
 pkgs/by-name/ba/backblaze-b2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 7feab2059fbd..1948edf4aebc 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -46,7 +46,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
-  pythonRelaxDeps = [ "phx-class-registry" ];
+  pythonRelaxDeps = [
+    "docutils"
+    "phx-class-registry"
+  ];
 
   nativeCheckInputs = with python3Packages; [
     backoff
