From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimdall: move override to improve eval
Date: Mon, 04 Aug 2025 18:36:10 +0000
Message-ID: <430993.patch.f7bde756ac98@nixpkgs.nixlore.dev>
In-Reply-To: <430993@nixpkgs.nixlore.dev>
References: <430993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430993/commits/f7bde756ac981d1f325e64126de89929591e1372
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-gui/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/he/heimdall-gui/package.nix

diff --git a/pkgs/by-name/he/heimdall-gui/package.nix b/pkgs/by-name/he/heimdall-gui/package.nix
new file mode 100644
index 000000000000..6a54d496fe50
--- /dev/null
+++ b/pkgs/by-name/he/heimdall-gui/package.nix
@@ -0,0 +1,7 @@
+{
+  heimdall,
+}:
+
+heimdall.override {
+  enableGUI = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 436c58acff81..d4f3f30c650e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3233,8 +3233,6 @@ with pkgs;
 
   heaptrack = libsForQt5.callPackage ../development/tools/profiling/heaptrack { };
 
-  heimdall-gui = heimdall.override { enableGUI = true; };
-
   headscale = callPackage ../servers/headscale { };
 
   highlight = callPackage ../tools/text/highlight {
