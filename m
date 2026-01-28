From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] palemoon-gtk2-bin: migrate to by-name
Date: Wed, 28 Jan 2026 16:01:05 +0000
Message-ID: <484768.patch.c9859bb98a4a@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768/commits/c9859bb98a4a9065947272ff6afbf586a2a488e7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palemoon-gtk2-bin/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix               | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/pa/palemoon-gtk2-bin/package.nix

diff --git a/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix b/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix
new file mode 100755
index 000000000000..67f265c42e77
--- /dev/null
+++ b/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix
@@ -0,0 +1,7 @@
+{
+  palemoon-bin,
+}:
+
+palemoon-bin.override {
+  withGTK3 = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb07db8df4e2..4ea0341af47d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11072,8 +11072,6 @@ with pkgs;
     };
   };
 
-  palemoon-gtk2-bin = palemoon-bin.override { withGTK3 = false; };
-
   pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
 
   pantalaimon-headless = callPackage ../applications/networking/instant-messengers/pantalaimon {
