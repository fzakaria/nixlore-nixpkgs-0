From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comet-gog: add comet-gog_heroic variant
Date: Sat, 29 Nov 2025 16:11:48 +0000
Message-ID: <466302.patch.3451b2ce4a00@nixpkgs.nixlore.dev>
In-Reply-To: <466302@nixpkgs.nixlore.dev>
References: <466302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466302/commits/3451b2ce4a00cbee40930a7e0c86894a64187c20
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a new package definition at pkgs/by-name/co/comet-gog_heroic/package.nix
that overrides comet-gog with comet-gog_kind = "heroic". Remove the old
inline comet-gog_heroic entry from all-packages.nix in favor of the
by-name structure.
---
 pkgs/by-name/co/comet-gog_heroic/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix              | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/comet-gog_heroic/package.nix

diff --git a/pkgs/by-name/co/comet-gog_heroic/package.nix b/pkgs/by-name/co/comet-gog_heroic/package.nix
new file mode 100644
index 000000000000..5d6de1aef100
--- /dev/null
+++ b/pkgs/by-name/co/comet-gog_heroic/package.nix
@@ -0,0 +1,7 @@
+{
+  comet-gog,
+}:
+
+comet-gog.override {
+  comet-gog_kind = "heroic";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 594372aac537..fb8f9d3bbb0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2456,8 +2456,6 @@ with pkgs;
 
   cmdpack = callPackages ../tools/misc/cmdpack { };
 
-  comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
-
   compass = callPackage ../development/tools/compass { };
 
   coreutils = callPackage ../tools/misc/coreutils { };
