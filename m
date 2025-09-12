From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mctc-lib: remove unneeded input
Date: Fri, 12 Sep 2025 18:48:29 +0000
Message-ID: <442441.patch.d1bc5c03f12e@nixpkgs.nixlore.dev>
In-Reply-To: <442441@nixpkgs.nixlore.dev>
References: <442441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442441/commits/d1bc5c03f12e56f4553df7c1c11c6f13bafdf0be
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix     | 2 +-
 pkgs/by-name/mc/mctc-lib/package.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index dec5d5510ff1..69c6777c9fc6 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -70,7 +70,7 @@ let
   grimmeCmake = lib.makeScope newScope (self: {
     mctc-lib = mctc-lib.override {
       buildType = "cmake";
-      inherit (self) jonquil toml-f;
+      inherit (self) jonquil;
     };
 
     toml-f = toml-f.override {
diff --git a/pkgs/by-name/mc/mctc-lib/package.nix b/pkgs/by-name/mc/mctc-lib/package.nix
index 96e2f68dadb5..41a09bf7261e 100644
--- a/pkgs/by-name/mc/mctc-lib/package.nix
+++ b/pkgs/by-name/mc/mctc-lib/package.nix
@@ -9,7 +9,6 @@
   cmake,
   pkg-config,
   python3,
-  toml-f,
   jonquil,
 }:
 
