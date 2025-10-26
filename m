From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solfege: build HTML help
Date: Sun, 26 Oct 2025 07:49:35 +0000
Message-ID: <455743.patch.4656593ed355@nixpkgs.nixlore.dev>
In-Reply-To: <455743@nixpkgs.nixlore.dev>
References: <455743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455743/commits/4656593ed3551c52f5894d8bc5d60a06bf0c0775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the HTML help files requires explicit building. Instructions
found in <solfege_src>/help/README.

With this change we can now successfully open "Help -> User manual".

Fixes: https://github.com/NixOS/nixpkgs/issues/455659
(cherry picked from commit 6f4c0c8c0521e09a12e50a3952d8f32d36db0fc1)
---
 pkgs/by-name/so/solfege/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/solfege/package.nix b/pkgs/by-name/so/solfege/package.nix
index 6c202d51f075..6098a00ac197 100644
--- a/pkgs/by-name/so/solfege/package.nix
+++ b/pkgs/by-name/so/solfege/package.nix
@@ -90,6 +90,10 @@ python3Packages.buildPythonApplication rec {
            default.config
   '';
 
+  postBuild = ''
+    make help/C/index.html
+  '';
+
   dontWrapGApps = true;
 
   preFixup = ''
