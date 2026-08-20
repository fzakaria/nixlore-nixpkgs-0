From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deluge: add support for custom plugins
Date: Thu, 20 Aug 2026 10:29:15 +0000
Message-ID: <554654.patch.a8ec19bc36ea@nixpkgs.nixlore.dev>
In-Reply-To: <554654@nixpkgs.nixlore.dev>
References: <554654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554654/commits/a8ec19bc36ea62423a39d2d5873a71f0b832a877
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 69480e853644..cabf467d657b 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -11,6 +11,7 @@
   librsvg,
   wrapGAppsHook3,
   nixosTests,
+  additionalPlugins ? [ ],
 }:
 
 let
@@ -103,7 +104,11 @@ let
             rm -r $out/${python3Packages.python.sitePackages}/deluge/ui/gtk3
             rm -r $out/share/{icons,man/man1/deluge-gtk*,pixmaps}
           ''
-      );
+      )
+      + (lib.concatMapStringsSep "\n" (p: ''
+        find "${p}/" -type f -name "*.egg" -print0 | \
+          xargs -n1 -0 -I{} -- ln -s {} $out/${python3Packages.python.sitePackages}/deluge/plugins
+      '') additionalPlugins);
 
       postFixup = ''
         for f in $out/lib/systemd/system/*; do
