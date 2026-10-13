From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solaar: add libnotify dependency
Date: Tue, 13 Oct 2026 21:38:19 +0000
Message-ID: <573782.patch.2a584df77cbb@nixpkgs.nixlore.dev>
In-Reply-To: <573782@nixpkgs.nixlore.dev>
References: <573782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573782/commits/2a584df77cbb6d96a1a3c185da650e03c7e1d9a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e40ccc53c53e1644e9e10de76b9f0bd6f9744688)
---
 pkgs/by-name/so/solaar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index 2bd83cb0d174..9dc5210eaf1c 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -8,9 +8,11 @@
   gdk-pixbuf,
   libappindicator,
   librsvg,
+  libnotify,
   upower,
   udevCheckHook,
   acl,
+  xvfb,
 }:
 
 # Although we copy in the udev rules here, you probably just want to use
@@ -44,6 +46,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libappindicator
     librsvg
     upower
+    libnotify
   ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -63,6 +66,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
     pytest-mock
     pytest-cov-stub
+    pytest-xvfb
+    xvfb
   ];
 
   preConfigure = ''
