From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typeshare: fix build
Date: Wed, 25 Nov 2026 17:47:33 +0000
Message-ID: <593182.patch.26f6143bfc64@nixpkgs.nixlore.dev>
In-Reply-To: <593182@nixpkgs.nixlore.dev>
References: <593182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593182/commits/26f6143bfc6463806789db341669ce3523e7b79d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 4b77dc16bfe15947d89b4f466ba701e7464496c6)
---
 pkgs/by-name/ty/typeshare/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ty/typeshare/package.nix b/pkgs/by-name/ty/typeshare/package.nix
index 2bcb52038126..693db1dd1044 100644
--- a/pkgs/by-name/ty/typeshare/package.nix
+++ b/pkgs/by-name/ty/typeshare/package.nix
@@ -25,6 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "go" ];
 
+  # Doctests with dangling doc comments fail since rust 1.99
+  preCheck = ''
+    substituteInPlace core/src/language/mod.rs \
+      --replace-fail '/// ```rust' '/// ```ignore'
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd typeshare \
       --bash <($out/bin/typeshare completions bash) \
