From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/homepage-dashboard: fix failing tests
Date: Mon, 04 Aug 2025 12:28:34 +0000
Message-ID: <430906.patch.520f14f89c89@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906/commits/520f14f89c89a02f85058c34044109add55019c3
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adjusts the test suite slightly
to request a more "static" asset to ensure that
the configuration is reflected.

Rather than request the full page, which requires
Javascript to be accurate, we request from the
API the configured bookmarks and the site
manifest which contains the configured title.
---
 nixos/tests/homepage-dashboard.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/homepage-dashboard.nix b/nixos/tests/homepage-dashboard.nix
index d654dcaf53df..0866e41ad4bf 100644
--- a/nixos/tests/homepage-dashboard.nix
+++ b/nixos/tests/homepage-dashboard.nix
@@ -7,6 +7,20 @@
     services.homepage-dashboard = {
       enable = true;
       settings.title = "test title rodUsEagid"; # something random/unique
+      bookmarks = [
+        {
+          Developer = [
+            {
+              nixpkgs = [
+                {
+                  abbr = "NX";
+                  href = "https://github.com/nixos/nixpkgs";
+                }
+              ];
+            }
+          ];
+        }
+      ];
     };
   };
 
@@ -19,8 +33,12 @@
     # Ensure /etc/homepage-dashboard is created.
     machine.succeed("test -d /etc/homepage-dashboard")
 
-    # Ensure that we see the custom title *only in the managed config*
-    page = machine.succeed("curl --fail http://localhost:8082/")
+    # Ensure that we see the custom title reflected in the manifest
+    page = machine.succeed("curl --fail http://localhost:8082/site.webmanifest?v=4")
     assert "test title rodUsEagid" in page, "Custom title not found"
+
+    # Ensure that we see the custom bookmarks on the page
+    page = machine.succeed("curl --fail http://127.0.0.1:8082/api/bookmarks")
+    assert "nixpkgs" in page, "Custom bookmarks not found"
   '';
 }
