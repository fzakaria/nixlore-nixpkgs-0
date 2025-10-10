From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucenepp: fix build with cmake4
Date: Fri, 10 Oct 2025 08:54:50 +0000
Message-ID: <450620.patch.ace70f5bf970@nixpkgs.nixlore.dev>
In-Reply-To: <450620@nixpkgs.nixlore.dev>
References: <450620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450620/commits/ace70f5bf970bc2fd2a93e08b4b9882d3ae40071
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://github.com/NixOS/nixpkgs/issues/450598
---
 pkgs/by-name/lu/lucenepp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lu/lucenepp/package.nix b/pkgs/by-name/lu/lucenepp/package.nix
index 158b6143d64b..d95cfb2ccaff 100644
--- a/pkgs/by-name/lu/lucenepp/package.nix
+++ b/pkgs/by-name/lu/lucenepp/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/luceneplusplus/LucenePlusPlus/commit/e6a376836e5c891577eae6369263152106b9bc02.patch";
       hash = "sha256-0mdVvrS0nTxSJXRzVdx2Zb/vm9aVxGfARG/QliRx7tA=";
     })
+    (fetchpatch {
+      name = "Bump-minimum-required-cmake-version-to-3_10.patch";
+      url = "https://github.com/luceneplusplus/LucenePlusPlus/commit/2857419531c45e542afdc52001a65733f4f9b128.patch";
+      hash = "sha256-qgXnDhJIa32vlw3MRLbOWsBMj67d9n+ZFLn+yHpU9Hk=";
+    })
   ];
 
   # Don't use the built in gtest - but the nixpkgs one requires C++14.
