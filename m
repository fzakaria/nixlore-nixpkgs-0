From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: 4.0.1 -> 4.0.4
Date: Tue, 20 Oct 2026 00:57:38 +0000
Message-ID: <576179.patch.6288fe6eafef@nixpkgs.nixlore.dev>
In-Reply-To: <576179@nixpkgs.nixlore.dev>
References: <576179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576179/commits/6288fe6eafef879d0b5817146d66ca9a6bda704c
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yurijmikhalevich/rclip/compare/v4.0.1...v4.0.4

Changelog: https://github.com/yurijmikhalevich/rclip/releases/tag/v4.0.4
---
 pkgs/by-name/rc/rclip/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index d56767ef1d84..0e6e02fb8bd0 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -7,7 +7,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rclip";
-  version = "4.0.1";
+  version = "4.0.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,9 +15,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "yurijmikhalevich";
     repo = "rclip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JP3c/OZWXqOi6Y2shBes7A2kh5jcaRS6YSRVkdzMUYY=";
+    hash = "sha256-Z/4E9Li41nJnjtLKI3PO8iZj1y+lQ4dtyBuYiQzA/js=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.11.12,<0.12.0" "uv-build"
+  '';
+
   build-system = with python3Packages; [
     uv-build
   ];
