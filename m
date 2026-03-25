From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] backblaze-b2: relax tabulate version constraint
Date: Wed, 25 Mar 2026 09:59:10 +0000
Message-ID: <503307.patch.a45e90e0963c@nixpkgs.nixlore.dev>
In-Reply-To: <503307@nixpkgs.nixlore.dev>
References: <503307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503307/commits/a45e90e0963cd283aa64b2e672887bcf7b9af39a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tabulate 0.10.0 is incompatible with the pinned ==0.9.0 requirement,
causing a build failure. Tested manually that listing files still works
---
 pkgs/by-name/ba/backblaze-b2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 2bd1ddf273a4..c581a11a372e 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -42,7 +42,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tqdm
   ];
 
-  pythonRelaxDeps = [ "docutils" ];
+  pythonRelaxDeps = [
+    "docutils"
+    "tabulate"
+  ];
 
   nativeCheckInputs = with python3Packages; [
     backoff
