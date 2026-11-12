From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame-tools: move to by-name
Date: Thu, 12 Nov 2026 22:58:07 +0000
Message-ID: <587414.patch.d5b3c95ffec5@nixpkgs.nixlore.dev>
In-Reply-To: <587414@nixpkgs.nixlore.dev>
References: <587414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587414/commits/d5b3c95ffec5e2b65711ca39a894268dac929837
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mame-tools/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix        | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ma/mame-tools/package.nix

diff --git a/pkgs/by-name/ma/mame-tools/package.nix b/pkgs/by-name/ma/mame-tools/package.nix
new file mode 100644
index 000000000000..c8ce32efc5bc
--- /dev/null
+++ b/pkgs/by-name/ma/mame-tools/package.nix
@@ -0,0 +1,4 @@
+{ lib, mame, ... }@args:
+lib.addMetaAttrs {
+  description = mame.meta.description + " (tools only)";
+} (lib.getOutput "tools" (mame.override (removeAttrs args [ "mame" ])))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491cd43689c3..a25b1e726097 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1108,10 +1108,6 @@ with pkgs;
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
-  mame-tools = lib.addMetaAttrs {
-    description = mame.meta.description + " (tools only)";
-  } (lib.getOutput "tools" mame);
-
   ppsspp-sdl =
     let
       argset = {
