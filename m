From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] meson: combine installShellCompletion calls
Date: Mon, 03 Aug 2026 00:20:46 +0000
Message-ID: <548621.patch.e39541fd761f@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/e39541fd761f2d8a45f033d3c401d087b1b62cea
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 1d3af8d5ccaa..978ef5872db9 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -162,8 +162,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   );
 
   postInstall = ''
-    installShellCompletion --zsh data/shell-completions/zsh/_meson
-    installShellCompletion --bash data/shell-completions/bash/meson
+    installShellCompletion \
+      --bash data/shell-completions/bash/meson \
+      --zsh data/shell-completions/zsh/_meson
   '';
 
   postFixup = ''
