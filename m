From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets: add nixos-anywhere
Date: Sun, 03 May 2026 20:26:43 +0000
Message-ID: <516218.patch.1d3e56b03d17@nixpkgs.nixlore.dev>
In-Reply-To: <516218@nixpkgs.nixlore.dev>
References: <516218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516218/commits/1d3e56b03d17bc199bc39aa03510ded597747e1e
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dc16f7ab3cd4..628f118b24d6 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -16,6 +16,7 @@
   editline,
   ncurses,
   clangStdenv,
+  nixos-anywhere,
   nixpkgs-review,
   nixpkgs-reviewFull,
   nil,
@@ -109,6 +110,10 @@ let
             stdenv = lixStdenv;
           };
 
+          nixos-anywhere = nixos-anywhere.override {
+            nix = self.lix;
+          };
+
           nixpkgs-review = nixpkgs-review.override {
             nix = self.lix;
           };
