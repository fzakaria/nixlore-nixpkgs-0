From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvNoCC: fix `extraBuildInputs` on Darwin
Date: Tue, 29 Jul 2025 15:05:44 +0000
Message-ID: <429386.patch.731391c2b9e7@nixpkgs.nixlore.dev>
In-Reply-To: <429386@nixpkgs.nixlore.dev>
References: <429386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429386/commits/731391c2b9e7b638eafe13799bfa2315895c2b66
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #371465
Fixes: 4928668e21d1efb681434c1caa95c449db9dd599
---
 pkgs/top-level/stage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index bfc2ee8f664c..90e842703417 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -54,8 +54,8 @@ in
 
   # `stdenv` without a C compiler. Passing in this helps avoid infinite
   # recursions, and may eventually replace passing in the full stdenv.
-  stdenvNoCC ? (
-    stdenv.override {
+  stdenvNoCC ? stdenv.override (
+    {
       cc = null;
       hasCC = false;
     }
