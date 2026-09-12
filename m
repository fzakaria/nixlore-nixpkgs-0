From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] guile-git: use guileImportsCheckHook
Date: Sat, 12 Sep 2026 18:05:43 +0000
Message-ID: <562657.patch.e80f238f98e6@nixpkgs.nixlore.dev>
In-Reply-To: <562657@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657/commits/e80f238f98e697e12fc709ed708d0473990efdcc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-git/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gu/guile-git/package.nix b/pkgs/by-name/gu/guile-git/package.nix
index 839cf537629e..203da06d5934 100644
--- a/pkgs/by-name/gu/guile-git/package.nix
+++ b/pkgs/by-name/gu/guile-git/package.nix
@@ -61,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e '94i (test-skip 1)' ./tests/proxy.scm
   '';
 
+  guileImportsCheck = [
+    "git"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
