From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mitmproxy: use aioquic_1_2
Date: Sat, 14 Nov 2026 21:52:14 +0000
Message-ID: <588368.patch.f3838a5edc74@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368/commits/f3838a5edc746a4f9f168aaeb52ea6a28cf8199f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitmproxy/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mi/mitmproxy/package.nix

diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
new file mode 100644
index 000000000000..464d1e6a92e4
--- /dev/null
+++ b/pkgs/by-name/mi/mitmproxy/package.nix
@@ -0,0 +1,11 @@
+{ python3Packages }:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      aioquic = final.aioquic_1_2;
+    }
+  );
+in
+with pythonPackages;
+toPythonApplication mitmproxy
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39785bc15551..84f287cff366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2275,8 +2275,6 @@ with pkgs;
 
   miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
 
-  mitmproxy = with python3Packages; toPythonApplication mitmproxy;
-
   mjpegtoolsFull = mjpegtools.override {
     withMinimal = false;
   };
