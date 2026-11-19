From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typeshare: fix build
Date: Thu, 19 Nov 2026 22:19:20 +0000
Message-ID: <590633.patch.4b77dc16bfe1@nixpkgs.nixlore.dev>
In-Reply-To: <590633@nixpkgs.nixlore.dev>
References: <590633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590633/commits/4b77dc16bfe15947d89b4f466ba701e7464496c6
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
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
