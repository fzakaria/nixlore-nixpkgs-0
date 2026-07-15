From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ttl: disable update check
Date: Wed, 15 Jul 2026 14:15:49 +0000
Message-ID: <542250.patch.75228a29e499@nixpkgs.nixlore.dev>
In-Reply-To: <542250@nixpkgs.nixlore.dev>
References: <542250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542250/commits/75228a29e4998881b85cbe68fe7a30cebb21a49b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update-check of ttl is now a feature. To deselect this
we have to disable all default features.

(cherry picked from commit bc2f01b11a16e294e9fdb4287902fa0f34c89757)
---
 pkgs/by-name/tt/ttl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
index 9414fbbf0929..a987fc3d23e6 100644
--- a/pkgs/by-name/tt/ttl/package.nix
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
+  # opt ouf of default features to deselect the update-check feature
+  buildNoDefaultFeatures = true;
+
   postInstall = ''
     installShellCompletion --cmd ttl \
       --bash <($out/bin/ttl --completions bash) \
