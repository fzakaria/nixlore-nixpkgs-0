From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvs-to-sqlite: 1.3.0 -> 1.3.1
Date: Thu, 30 Apr 2026 18:31:55 +0000
Message-ID: <515124.patch.6af68b9b6e74@nixpkgs.nixlore.dev>
In-Reply-To: <515124@nixpkgs.nixlore.dev>
References: <515124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515124/commits/6af68b9b6e74eb9f4abf8acee1c6958ea705f937
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvs-to-sqlite/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/cs/csvs-to-sqlite/package.nix b/pkgs/by-name/cs/csvs-to-sqlite/package.nix
index ebc7e679edd9..3093d386754e 100644
--- a/pkgs/by-name/cs/csvs-to-sqlite/package.nix
+++ b/pkgs/by-name/cs/csvs-to-sqlite/package.nix
@@ -2,35 +2,20 @@
   lib,
   python3,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "csvs-to-sqlite";
-  version = "1.3";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "csvs-to-sqlite";
     rev = finalAttrs.version;
-    hash = "sha256-wV6htULG3lg2IhG2bXmc/9vjcK8/+WA7jm3iJu4ZoOE=";
+    hash = "sha256-hjimoIoHJdDyKzoJfWdRONUh7yLsR/d8n8zYbb6BKhk=";
   };
 
-  patches = [
-    # https://github.com/simonw/csvs-to-sqlite/pull/92
-    (fetchpatch {
-      name = "pandas2-compatibility-1.patch";
-      url = "https://github.com/simonw/csvs-to-sqlite/commit/fcd5b9c7485bc7b95bf2ed9507f18a60728e0bcb.patch";
-      hash = "sha256-ZmaNWxsqeNw5H5gAih66DLMmzmePD4no1B5mTf8aFvI=";
-    })
-    (fetchpatch {
-      name = "pandas2-compatibility-2.patch";
-      url = "https://github.com/simonw/csvs-to-sqlite/commit/3d190aa44e8d3a66a9a3ca5dc11c6fe46da024df.patch";
-      hash = "sha256-uYUH0Mhn6LIf+AHcn6WuCo5zFuSNWOZBM+AoqkmMnSI=";
-    })
-  ];
-
   build-system = with python3.pkgs; [
     setuptools
   ];
