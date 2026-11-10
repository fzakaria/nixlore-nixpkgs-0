From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] lib/modules/collectStructuredModules: inline error checking
Date: Tue, 10 Nov 2026 17:56:26 +0000
Message-ID: <586292.patch.87c65ad44a92@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/87c65ad44a92810b593e4bbc6259263e5ec77343
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Negate the original condition with DeMorgans.
---
 lib/modules.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 8bb62eed8b20..42e8d64dedb9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -543,10 +543,11 @@ let
           modules = genList (
             i:
             let
-              m = loadModule (elemAt imports i) "${key}:anon-${toString (i + 1)}" _file;
-              module = if class == null || m._class == null || m._class == class then m else throwClassMismatch m;
+              module = loadModule (elemAt imports i) "${key}:anon-${toString (i + 1)}" _file;
             in
-            if module.imports == [ ] then
+            if class != null && module._class != null && module._class != class then
+              throwClassMismatch module
+            else if module.imports == [ ] then
               # can't recurse deeper
               {
                 key = module.key;
