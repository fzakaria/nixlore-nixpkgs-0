From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs-macport: fix build
Date: Wed, 20 Aug 2025 02:06:13 +0000
Message-ID: <435148.patch.a8ea016dd8b3@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148/commits/a8ea016dd8b38a3f9fecfe815b228f3850b56722
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t love how this is separated from the actual declaration of
the source, but it seems to be what we have to do.

Fixes: 4a2ad8134b8b40f198c71f7d8d84467d250cd714
---
 pkgs/applications/editors/emacs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 1ac714c15575..24f722bf37b1 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -31,6 +31,11 @@ lib.makeScope pkgs.newScope (
       withPgtk = true;
     };
 
-    emacs29-macport = callPackage (self.sources.emacs29-macport) inheritedArgs;
+    emacs29-macport = callPackage (self.sources.emacs29-macport) (
+      inheritedArgs
+      // {
+        srcRepo = true;
+      }
+    );
   }
 )
