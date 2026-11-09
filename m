From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cosmic-ext-applet-sysinfo: Fix build with system aws-lc
Date: Mon, 09 Nov 2026 22:11:21 +0000
Message-ID: <585732.patch.b36b1f767205@nixpkgs.nixlore.dev>
In-Reply-To: <585732@nixpkgs.nixlore.dev>
References: <585732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585732/commits/b36b1f76720524ac38dbc35e898cd259ff088907
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index a045b20e167b..3edc2858a57c 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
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
 
