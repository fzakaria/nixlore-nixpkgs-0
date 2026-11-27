From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magic-wormhole: 0.24.0 -> 0.25.0
Date: Fri, 27 Nov 2026 09:30:03 +0000
Message-ID: <594039.patch.08e6d2e7aaf5@nixpkgs.nixlore.dev>
In-Reply-To: <594039@nixpkgs.nixlore.dev>
References: <594039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594039/commits/08e6d2e7aaf5580dfaef7857c25e85d2121d4492
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole/compare/refs/tags/0.24.0...refs/tags/0.25.0
https://github.com/magic-wormhole/magic-wormhole/blob/refs/tags/0.25.0/NEWS.md

(cherry picked from commit d3131f4742a98f49b297c1493d3a0787c6964b9d)
---
 .../development/python-modules/magic-wormhole/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index d5aef570ca8b..e0201109c2af 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "magic-wormhole";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "magic-wormhole";
     repo = "magic-wormhole";
     tag = finalAttrs.version;
-    hash = "sha256-aY8dI5K2qroY+Nbc00R5XK0AjHpdnXFYWABgPqf8gQ8=";
+    hash = "sha256-/0zszNZpWBcpjO/8Fi+vvTLAKf9+c0jAsIuhQFRJ4Mw=";
   };
 
   postPatch =
@@ -109,14 +109,14 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   postInstall = ''
-    install -Dm644 docs/wormhole.1 $out/share/man/man1/wormhole.1
+    installManPage docs/wormhole.1
 
     # https://github.com/magic-wormhole/magic-wormhole/issues/619
     installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
       --bash wormhole_complete.bash \
       --fish wormhole_complete.fish \
       --zsh wormhole_complete.zsh
-    rm $out/wormhole_complete.*
+    rm $out/share/*/*/wormhole_complete.*
   '';
 
   passthru.updateScript = gitUpdater { };
