From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] lib/modules/collectStructuredModules: prevent no-op concat
Date: Thu, 05 Nov 2026 08:13:58 +0000
Message-ID: <583510.patch.20768b1ba6bb@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/20768b1ba6bb08cfe76a2c234b8f8a898fce0490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 52f1b0977060..0958fbcc65d9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -547,18 +547,16 @@ let
               module = module;
               modules = collectedImports.modules;
               disabled =
-                (
-                  if module.disabledModules != [ ] then
-                    [
-                      {
-                        file = module._file;
-                        disabled = module.disabledModules;
-                      }
-                    ]
-                  else
-                    [ ]
-                )
-                ++ collectedImports.disabled;
+                if module.disabledModules != [ ] then
+                  [
+                    {
+                      file = module._file;
+                      disabled = module.disabledModules;
+                    }
+                  ]
+                  ++ collectedImports.disabled
+                else
+                  collectedImports.disabled;
             }
           ) initialModules
         );
