From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fish-lsp: prevent bot bumps on pre-releases
Date: Thu, 14 Aug 2025 19:47:54 +0000
Message-ID: <433761.patch.daf549d807d1@nixpkgs.nixlore.dev>
In-Reply-To: <433761@nixpkgs.nixlore.dev>
References: <433761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433761/commits/daf549d807d1100a285939497a5182a29ad45f09
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index 52f6af662810..2a6449a93b1f 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -75,7 +75,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doDist = false;
 
-  passthru.updateScript = nix-update-script { };
+  # fish-lsp adds tags for all its pre-release versions, which leads to
+  # incorrect r-ryantm bumps. This regex allows a dash at the end followed by a
+  # number (like `v1.0.9-1`). but it prevents matches with a dash followed by
+  # text (like `v1.0.11-pre.10`). or, of course, no dash at all
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v\\d+\\.\\d+\\.\\d+(?:-\\d+)?$"
+    ];
+  };
 
   meta = {
     description = "LSP implementation for the fish shell language";
