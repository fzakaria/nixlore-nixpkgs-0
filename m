From: "Tristan Partin" <tristan@partin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mjmap: fix version check
Date: Tue, 04 Aug 2026 21:32:30 +0000
Message-ID: <549306.patch.bf670ee8e20e@nixpkgs.nixlore.dev>
In-Reply-To: <549306@nixpkgs.nixlore.dev>
References: <549306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549306/commits/bf670ee8e20e79a5db7699bb03d6ff5b22ffbd82
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versionCheckProgram is not how to properly perform the version check.
Because doInstallCheck was never true, the version check was never run.

Signed-off-by: Tristan Partin <tristan@partin.io>
---
 pkgs/by-name/mj/mjmap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index 8bd3d74f477e..38009dc629be 100644
--- a/pkgs/by-name/mj/mjmap/package.nix
+++ b/pkgs/by-name/mj/mjmap/package.nix
@@ -32,7 +32,7 @@ buildGoModule {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  versionCheckProgram = "mjmap";
+  doInstallCheck = true;
 
   postBuild = ''
     make mjmap.1
