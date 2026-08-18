From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] memtree: migrate to finalAttrs
Date: Tue, 18 Aug 2026 19:12:42 +0000
Message-ID: <554025.patch.8c9c73dd14d9@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/8c9c73dd14d9c8ff7072a9e80a51e0c596412c00
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index 5df0f8768ab6..d6a641405451 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -5,7 +5,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "memtree";
   version = "0.1.0-unstable-2025-06-10";
   pyproject = true;
@@ -47,4 +47,4 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.isc;
   };
-}
+})
