From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.tkinter-gl: run python with -P
Date: Tue, 17 Nov 2026 18:55:56 +0000
Message-ID: <589612.patch.8e1faf63ad43@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/8e1faf63ad435f79214b2ba5208b0a665fd2ed55
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/tkinter-gl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
index 1ecd475152bd..f9b19fd346ff 100644
--- a/pkgs/development/python-modules/tkinter-gl/default.nix
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     runHook preCheck
 
     export HOME=$TMPDIR
-    xvfb-run --auto-display ${python.interpreter} ${./square.py}
+    xvfb-run --auto-display ${python.interpreter} -P ${./square.py}
 
     runHook postCheck
   '';
