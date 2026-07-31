From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-monitor: enable GPU monitoring
Date: Fri, 31 Jul 2026 08:40:44 +0000
Message-ID: <547684.patch.d0995d75555e@nixpkgs.nixlore.dev>
In-Reply-To: <547684@nixpkgs.nixlore.dev>
References: <547684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547684/commits/d0995d75555efd115cbf539a1107129742050b56
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-monitor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
index 5606bf8d0da3..120673e3306b 100644
--- a/pkgs/by-name/co/cosmic-monitor/package.nix
+++ b/pkgs/by-name/co/cosmic-monitor/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   just,
   libcosmicAppHook,
+  autoAddDriverRunpath,
   nixosTests,
   nix-update-script,
 }:
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just
     libcosmicAppHook
     rustPlatform.bindgenHook
+    autoAddDriverRunpath # for GPU monitoring
   ];
 
   dontUseJustBuild = true;
