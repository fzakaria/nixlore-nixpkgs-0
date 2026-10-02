From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solaar: add libnotify dependency
Date: Fri, 02 Oct 2026 21:48:08 +0000
Message-ID: <569595.patch.e40ccc53c53e@nixpkgs.nixlore.dev>
In-Reply-To: <569595@nixpkgs.nixlore.dev>
References: <569595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569595/commits/e40ccc53c53e1644e9e10de76b9f0bd6f9744688
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index b61af821e2b5..ff9f48055a39 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -10,9 +10,11 @@
   hidapi,
   libappindicator,
   librsvg,
+  libnotify,
   upower,
   udevCheckHook,
   acl,
+  xvfb,
 }:
 
 # Although we copy in the udev rules here, you probably just want to use
@@ -52,6 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libappindicator
     upower
+    libnotify
   ];
 
   propagatedBuildInputs =
@@ -75,6 +78,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
     pytest-mock
     pytest-cov-stub
+    pytest-xvfb
+    xvfb
   ];
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
