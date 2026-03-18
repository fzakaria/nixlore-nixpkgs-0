From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotier: fix build with boost 1.89+
Date: Wed, 18 Mar 2026 20:57:04 +0000
Message-ID: <501145.patch.12ea0da0c25a@nixpkgs.nixlore.dev>
In-Reply-To: <501145@nixpkgs.nixlore.dev>
References: <501145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501145/commits/12ea0da0c25a478bbedaf22bae501824b02802ee
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotier/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
index 5869026758de..0f6acdfc068a 100644
--- a/pkgs/by-name/au/autotier/package.nix
+++ b/pkgs/by-name/au/autotier/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # Fix build with boost 1.89+ where boost_system stub library has been removed
+    substituteInPlace makefile --replace-fail "-lboost_system" ""
+  '';
+
   # Required by rocksdb after 10.7.5
   env.EXTRA_CFLAGS = "-std=c++20 -fno-char8_t";
 
