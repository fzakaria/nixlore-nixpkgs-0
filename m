From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-ext-applet-weather: Fix build with system aws-lc
Date: Mon, 09 Nov 2026 22:11:22 +0000
Message-ID: <585732.patch.c611080cf2f9@nixpkgs.nixlore.dev>
In-Reply-To: <585732@nixpkgs.nixlore.dev>
References: <585732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585732/commits/c611080cf2f9ff16381698b320c8a77657d98f1e
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/co/cosmic-ext-applet-weather/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
index 4df248065daa..d1c1b41b448e 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   libcosmicAppHook,
   just,
+  aws-lc,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage {
@@ -25,6 +26,10 @@ rustPlatform.buildRustPackage {
     just
   ];
 
+  buildInputs = [
+    aws-lc
+  ];
+
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
