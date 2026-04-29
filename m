From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lychee.tests.network: use with subtest
Date: Wed, 29 Apr 2026 08:45:15 +0000
Message-ID: <514684.patch.d8e48b9c9d1b@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684/commits/d8e48b9c9d1bce8f075a372cc4fd7788fd05d842
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lychee/tests/network.nix | 42 +++++++++++-------------
 1 file changed, 20 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ly/lychee/tests/network.nix b/pkgs/by-name/ly/lychee/tests/network.nix
index 80345dc840e1..9ed8e4b8e260 100644
--- a/pkgs/by-name/ly/lychee/tests/network.nix
+++ b/pkgs/by-name/ly/lychee/tests/network.nix
@@ -55,31 +55,29 @@ in
         curl --fail -v http://example
     """)
 
-    # FAILURE CASE
+    # TEST CASES
 
-    client.succeed("""
-        exec 1>&2
-        r=0
-        ${lib.getExe check.online} || {
-          r=$?
-        }
-        if [[ $r -ne 2 ]]; then
-            echo "lycheeLinkCheck unexpected exit code $r"
-            exit 1
-        fi
-    """)
-
-    # SUCCESS CASE
-
-    example.succeed("""
-        echo '<h1>foo</h1>' > /var/www/example/foo.html
-    """)
+    with subtest("online check detects broken links"):
+        client.succeed("""
+            exec 1>&2
+            r=0
+            ${lib.getExe check.online} || {
+              r=$?
+            }
+            if [[ $r -ne 2 ]]; then
+                echo "lycheeLinkCheck unexpected exit code $r"
+                exit 1
+            fi
+        """)
 
-    client.succeed("""
-        ${lib.getExe check.online}
-    """)
+    with subtest("online check succeeds when links are fixed"):
+        example.succeed("""
+            echo '<h1>foo</h1>' > /var/www/example/foo.html
+        """)
 
-    # EXTRA ARGS CASE: verify extraArgs are passed through to online wrapper
+        client.succeed("""
+            ${lib.getExe check.online}
+        """)
 
     with subtest("extraArgs are passed to the online wrapper"):
         client.succeed("""
