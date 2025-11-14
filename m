From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] git-sim: fix av override
Date: Fri, 14 Nov 2025 15:04:17 +0000
Message-ID: <461602.patch.6152c6d0a24b@nixpkgs.nixlore.dev>
In-Reply-To: <461602@nixpkgs.nixlore.dev>
References: <461602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461602/commits/6152c6d0a24bd8217c182f31c8291df3ab35173c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sim/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/git-sim/package.nix b/pkgs/by-name/gi/git-sim/package.nix
index 093a54006f7a..d3a072799348 100644
--- a/pkgs/by-name/gi/git-sim/package.nix
+++ b/pkgs/by-name/gi/git-sim/package.nix
@@ -13,17 +13,7 @@
 let
   defaultOverrides = [
     (self: super: {
-      av = (
-        super.av.overridePythonAttrs rec {
-          version = "13.1.0";
-          src = fetchFromGitHub {
-            owner = "PyAV-Org";
-            repo = "PyAV";
-            tag = "v${version}";
-            hash = "sha256-x2a9SC4uRplC6p0cD7fZcepFpRidbr6JJEEOaGSWl60=";
-          };
-        }
-      );
+      av = self.av_13;
     })
   ];
 
