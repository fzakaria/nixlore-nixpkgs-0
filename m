From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinygo: fix build id flag override
Date: Sun, 01 Nov 2026 18:53:40 +0000
Message-ID: <581881.patch.976e1d8bbe34@nixpkgs.nixlore.dev>
In-Reply-To: <581881@nixpkgs.nixlore.dev>
References: <581881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581881/commits/976e1d8bbe34756743d8a857770f9e752b31d8e5
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 609f8fdc3236..a189fe1198d8 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -102,7 +102,7 @@ buildGoModule (finalAttrs: {
     export PATH=${bootstrapTools}:$PATH
     export HOME=$TMPDIR
 
-    ldflags=("''$ldflags[@]/\"-buildid=\"")
+    ldflags=("''${ldflags[@]/-buildid=}")
   '';
 
   postBuild = ''
