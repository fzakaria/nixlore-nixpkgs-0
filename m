From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland-run: 0.0.4 -> 0.0.5
Date: Fri, 20 Feb 2026 08:40:30 +0000
Message-ID: <492408.patch.3436ee0382c8@nixpkgs.nixlore.dev>
In-Reply-To: <492408@nixpkgs.nixlore.dev>
References: <492408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492408/commits/3436ee0382c8785fd2b80ae231df961163f340e2
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland-run/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
index f6fc6ff93615..aeb5c2048efb 100644
--- a/pkgs/by-name/xw/xwayland-run/package.nix
+++ b/pkgs/by-name/xw/xwayland-run/package.nix
@@ -12,9 +12,12 @@
   withKwin ? false,
   kdePackages,
   withMutter ? false,
-  gnome,
+  mutter,
   withDbus ? withMutter,
+  phoc,
+  withPhoc ? false,
   dbus, # Since 0.0.3, mutter compositors run with their own DBUS sessions
+  xwayland-run,
 }:
 let
   compositors = [
@@ -22,19 +25,20 @@ let
   ]
   ++ lib.optional withCage cage
   ++ lib.optional withKwin kdePackages.kwin
-  ++ lib.optional withMutter gnome.mutter
+  ++ lib.optional withMutter mutter
+  ++ lib.optional withPhoc phoc
   ++ lib.optional withDbus dbus;
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "xwayland-run";
-  version = "0.0.4";
+  version = "0.0.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "ofourdan";
     repo = "xwayland-run";
     rev = finalAttrs.version;
-    hash = "sha256-FP/2KNPehZEGKXr+fKdVj4DXzRMpfc3x7K6vH6ZsGdo=";
+    hash = "sha256-TVoMbFQ5OIJkTX3/tuwylW+Bdx/gl1omObj0c3JjICM=";
   };
 
   pyproject = false;
@@ -71,6 +75,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       }
   '';
 
+  passthru.tests = {
+    build = xwayland-run.override {
+      withCage = true;
+      withKwin = true;
+      withMutter = true;
+      withPhoc = true;
+    };
+  };
+
   meta = {
     changelog = "https://gitlab.freedesktop.org/ofourdan/xwayland-run/-/releases/${finalAttrs.src.rev}";
     description = "Set of small utilities revolving around running Xwayland and various Wayland compositor headless";
