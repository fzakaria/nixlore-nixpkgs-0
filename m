From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] basicswap: fix build
Date: Tue, 26 Aug 2025 10:07:03 +0000
Message-ID: <437071.patch.f688ab8422c7@nixpkgs.nixlore.dev>
In-Reply-To: <437071@nixpkgs.nixlore.dev>
References: <437071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437071/commits/f688ab8422c78678a55a14a336273abf265a31b1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index cf66255cd150..b075824140ad 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -38,6 +38,12 @@ let
           rev = "932366c9d4d8e487162b5c1b2a2d9693e24e0483";
           hash = "sha256-zOekPmP1zR/S+zxq/7OrEz24k8SInlsB+wJ8kPlmqe4=";
         };
+        patches = [ ];
+        preCheck = ''
+          rm -rf src/coincurve
+          # don't run benchmark tests
+          rm tests/test_bench.py
+        '';
       });
   bindir = linkFarm "bindir" (
     lib.mapAttrs (_: p: "${lib.getBin p}/bin") {
