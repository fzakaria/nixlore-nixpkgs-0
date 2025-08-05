From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jalv-qt: move override out of top-level to reduce thunks
Date: Tue, 05 Aug 2025 14:33:52 +0000
Message-ID: <431187.patch.23a30037a4ff@nixpkgs.nixlore.dev>
In-Reply-To: <431187@nixpkgs.nixlore.dev>
References: <431187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431187/commits/23a30037a4ffc3d22913542505007b035c04361f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jalv-qt/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ja/jalv-qt/package.nix

diff --git a/pkgs/by-name/ja/jalv-qt/package.nix b/pkgs/by-name/ja/jalv-qt/package.nix
new file mode 100644
index 000000000000..ee809682e2e1
--- /dev/null
+++ b/pkgs/by-name/ja/jalv-qt/package.nix
@@ -0,0 +1,7 @@
+{
+  jalv,
+}:
+
+jalv.override {
+  useQt = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64bfcdaa731..c824b983bb8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12577,8 +12577,6 @@ with pkgs;
   jackmix = libsForQt5.callPackage ../applications/audio/jackmix { };
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
-  jalv-qt = jalv.override { useQt = true; };
-
   js8call = qt5.callPackage ../applications/radio/js8call { };
 
   jwm = callPackage ../applications/window-managers/jwm { };
