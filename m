From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] lib/modules/collectStructuredModules: move let variable downwards
Date: Tue, 10 Nov 2026 17:56:25 +0000
Message-ID: <586292.patch.5d01c42e0bed@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/5d01c42e0bed2229c8320d82aff00b13dfd8cd16
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by Philip in review.
---
 lib/modules.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6c2d73f9be43..8bb62eed8b20 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -545,7 +545,6 @@ let
             let
               m = loadModule (elemAt imports i) "${key}:anon-${toString (i + 1)}" _file;
               module = if class == null || m._class == null || m._class == class then m else throwClassMismatch m;
-              collectedImports = collectStructuredModules module;
             in
             if module.imports == [ ] then
               # can't recurse deeper
@@ -561,6 +560,9 @@ let
                 ];
               }
             else
+              let
+                collectedImports = collectStructuredModules module;
+              in
               {
                 key = module.key;
                 module = module;
