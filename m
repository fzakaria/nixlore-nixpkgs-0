From: "Kai" <450507+neko-kai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: add pygobject3 and dbus-python to keyd-application-mapper script dependencies
Date: Thu, 08 Jan 2026 17:08:22 +0000
Message-ID: <478140.patch.77003235d6b9@nixpkgs.nixlore.dev>
In-Reply-To: <478140@nixpkgs.nixlore.dev>
References: <478140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478140/commits/77003235d6b9edd386961a3e01b026809c2ef2ee
X-GitHub-Login: neko-kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyd/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
index 7eeb3ad62f87..f041a188abb5 100644
--- a/pkgs/by-name/ke/keyd/package.nix
+++ b/pkgs/by-name/ke/keyd/package.nix
@@ -27,7 +27,11 @@ let
         --replace-fail /bin/sh ${runtimeShell}
     '';
 
-    propagatedBuildInputs = with python3Packages; [ xlib ];
+    propagatedBuildInputs = with python3Packages; [
+      xlib
+      pygobject3.out
+      dbus-python.out
+    ];
 
     dontBuild = true;
 
