From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.authelia: Fix asserts always returning True
Date: Sun, 13 Sep 2026 08:56:16 +0000
Message-ID: <562831.patch.d9e29a1807c1@nixpkgs.nixlore.dev>
In-Reply-To: <562831@nixpkgs.nixlore.dev>
References: <562831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562831/commits/d9e29a1807c1da3f41086c1043e9f6fa33b51f22
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/authelia.nix | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/authelia.nix b/nixos/tests/authelia.nix
index 256c92cd706e..685ae5965347 100644
--- a/nixos/tests/authelia.nix
+++ b/nixos/tests/authelia.nix
@@ -151,6 +151,8 @@
   };
 
   testScript = ''
+    from datetime import timedelta
+
     start_all()
 
     authelia.wait_for_unit("simplehttp.service")
@@ -159,14 +161,28 @@
     authelia.wait_for_open_port(443)
     authelia.wait_for_unit("multi-user.target")
 
+    # FIXME: Authelia currently does not notify systemd of its readiness.
+    # Set the service with Type=notify and remove this when the following PR is merged
+    # and available in a release: https://github.com/authelia/authelia/pull/12772
+    authelia.wait_until_succeeds(
+      "curl --insecure -sSf -H Host:auth.example.com https://authelia:443/",
+      timeout=timedelta(seconds=10)
+    )
+
     with subtest("Check for authelia"):
       # expect the login page
-      assert "Login - Authelia", "could not reach authelia" in \
-        authelia.succeed("curl --insecure -sSf -H Host:auth.example.com https://authelia:443/")
+      t.assertIn(
+        "<noscript>You need to enable JavaScript to run this app.</noscript>",
+        authelia.succeed("curl --insecure -sSf -H Host:auth.example.com https://authelia:443/"),
+        "Login - Authelia"
+      )
 
     with subtest("Check contacting basic http server via traefik with https works"):
-      assert "hello", "could not reach raw static site" in \
-        authelia.succeed("curl --insecure -sSf -H Host:static.example.com https://authelia:443/")
+      t.assertIn(
+        "hello",
+        authelia.succeed("curl --insecure -sSf -H Host:static.example.com https://authelia:443/"),
+        "could not reach raw static site"
+      )
 
     with subtest("Test traefik and authelia"):
       with subtest("No details fail"):
@@ -175,7 +191,10 @@
         authelia.fail("curl --insecure -sSf -u 'bob:wordpass' -H Host:static-basic-auth.example.com https://authelia:443/")
         authelia.fail("curl --insecure -sSf -u 'alice:password' -H Host:static-basic-auth.example.com https://authelia:443/")
       with subtest("Correct details pass"):
-        assert "hello", "could not reach authed static site with valid credentials" in \
-          authelia.succeed("curl --insecure -sSf -u 'bob:password' -H Host:static-basic-auth.example.com https://authelia:443/")
+        t.assertIn(
+          "hello",
+          authelia.succeed("curl --insecure -sSf -u 'bob:password' -H Host:static-basic-auth.example.com https://authelia:443/"),
+          "could not reach authed static site with valid credentials"
+        )
   '';
 }
