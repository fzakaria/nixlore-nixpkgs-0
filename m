From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.named-workspaces: fix build
Date: Sun, 22 Feb 2026 18:53:25 +0000
Message-ID: <493095.patch.f78d5ba85d51@nixpkgs.nixlore.dev>
In-Reply-To: <493095@nixpkgs.nixlore.dev>
References: <493095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493095/commits/f78d5ba85d51eaa420575e843fa837d1822fa3d9
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 494262b34a28..61c73706c2f3 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -243,4 +243,11 @@ lib.trivial.pipe super [
       rm utilities-teatime.svg
     '';
   })
+
+  (patchExtension "named-workspaces@a31.at" {
+    postPatch = ''
+      # remove duplicate schema file
+      rm schemas/org.gnome.shell.extensions.workspace-name.gschema.xml
+    '';
+  })
 ]
