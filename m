From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-grip: remove broken updateScript
Date: Tue, 14 Apr 2026 17:35:19 +0000
Message-ID: <510032.patch.9972704c55b9@nixpkgs.nixlore.dev>
In-Reply-To: <510032@nixpkgs.nixlore.dev>
References: <510032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510032/commits/9972704c55b9c05c93ff56e291849b05df3e3287
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous gitUpdater path used the generic updater, which only
rewrote the source version/hash and did not handle buildGoModule's
vendorHash correctly when dependencies changed.

Other Go packages are updated successfully by the bot without setting
updateScript, which lets it use its normal Go-aware updater path
instead.
---
 pkgs/by-name/go/go-grip/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/go/go-grip/package.nix b/pkgs/by-name/go/go-grip/package.nix
index b71aafa0fc7e..32d1738e88f7 100644
--- a/pkgs/by-name/go/go-grip/package.nix
+++ b/pkgs/by-name/go/go-grip/package.nix
@@ -2,7 +2,6 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  gitUpdater,
 }:
 buildGoModule (finalAttrs: {
   pname = "go-grip";
@@ -17,8 +16,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-QsLiCsFY6nI85jsEZtAgmObEKpBSZWhzZk+TlukM8JU=";
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
   meta = {
     description = "Preview Markdown files locally before committing them";
     homepage = "https://github.com/chrishrb/go-grip";
