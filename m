From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/55] rebuilderd: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:31 +0000
Message-ID: <582104.patch.cabc187acc42@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/cabc187acc422e3747af64e8c783c93f1cbc2d07
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rebuilderd/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
index 111c9fc87332..acdfadb52ea1 100644
--- a/pkgs/by-name/re/rebuilderd/package.nix
+++ b/pkgs/by-name/re/rebuilderd/package.nix
@@ -81,9 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       done
     '';
 
-  preCheck = ''
-    export SSL_CERT_FILE=${cacert.out}/etc/ssl/certs/ca-bundle.crt
-  '';
+  nativeCheckInputs = [ cacert ];
 
   __darwinAllowLocalNetworking = true;
 
