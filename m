From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] xfr: disable update check
Date: Wed, 22 Jul 2026 18:48:38 +0000
Message-ID: <544639.patch.83dd677f8107@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/83dd677f8107afd73609c399b2a5698c41da99f0
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update-check of xfr is a feature. To deselect this we have to
disable all default features.

Add back the discovery feature which is currently the second
default feature and i see no reason not to keep it.

(cherry picked from commit 2730857e2b6f451c8a8e66b7f8058e9ecab059f2)
---
 pkgs/by-name/xf/xfr/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xf/xfr/package.nix b/pkgs/by-name/xf/xfr/package.nix
index c422347b3efa..f8f527b9ba05 100644
--- a/pkgs/by-name/xf/xfr/package.nix
+++ b/pkgs/by-name/xf/xfr/package.nix
@@ -24,8 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     versionCheckHook
   ];
+
   doInstallCheck = true;
 
+  # opt ouf of default features to deselect the update-check feature
+  buildNoDefaultFeatures = true;
+
+  buildFeatures = [
+    "discovery"
+  ];
+
   postInstall = ''
     installShellCompletion --cmd xfr \
       --bash <($out/bin/xfr --completions bash) \
