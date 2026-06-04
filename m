From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lib.modules.mergeModules: only include config in list if nonempty
Date: Thu, 04 Jun 2026 15:52:06 +0000
Message-ID: <528010.patch.5ce0d7c42771@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/5ce0d7c42771cc69c0dacfb6415be85cf8f75001
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1e7cfacd0bd6..69c8b201de8b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -798,10 +798,13 @@ let
     mergeModules' prefix modules (
       concatMap (
         m:
-        map (config: {
-          file = m._file;
-          inherit config;
-        }) (pushDownProperties m.config)
+        if m.config != { } then
+          map (config: {
+            file = m._file;
+            inherit config;
+          }) (pushDownProperties m.config)
+        else
+          [ ]
       ) modules
     );
 
