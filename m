From: "Daniel Bast" <2790401+dbast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomnix: 1.8.0 -> 1.9.0
Date: Tue, 06 Oct 2026 20:40:18 +0000
Message-ID: <571040.patch.a5f048f7aa98@nixpkgs.nixlore.dev>
In-Reply-To: <571040@nixpkgs.nixlore.dev>
References: <571040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571040/commits/a5f048f7aa982f98ddeaf7024a9ddbd0182baa04
X-GitHub-Login: dbast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tiiuae/sbomnix/releases/tag/v1.9.0

Sync dependencies with upstream pyproject.toml:
- add license-expression, a direct dependency since v1.8.0
  (upstream 599fd479) that was only satisfied transitively
  via reuse
- drop pyrate-limiter, a leftover from the removed
  pyrate-limiter_2 override (18ba36899b26); it was never an
  upstream dependency and still arrives via requests-ratelimiter
---
 pkgs/by-name/sb/sbomnix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index 6220091fb1bf..8180b33f1a51 100644
--- a/pkgs/by-name/sb/sbomnix/package.nix
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -10,14 +10,14 @@
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sbomnix";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiiuae";
     repo = "sbomnix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oMIFcfjbt+lgAcdJbA64opu1qCwUVUIEukotqQEox3Q=";
+    hash = "sha256-p4a7fE6fXfk27o9Ekv6zorwLGza6KdKa3yDd+KRvP3c=";
 
     # Remove documentation as it contains references to nix store
     postFetch = ''
@@ -47,11 +47,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     dfdiskcache
     graphviz
     filelock
+    license-expression
     numpy
     packageurl-python
     packaging
     pandas
-    pyrate-limiter
     requests
     requests-cache
     requests-ratelimiter
