From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nginx.auth: check that nginx can hash passwords
Date: Wed, 28 Oct 2026 16:59:13 +0000
Message-ID: <580128.patch.85857cb187b5@nixpkgs.nixlore.dev>
In-Reply-To: <580128@nixpkgs.nixlore.dev>
References: <580128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580128/commits/85857cb187b504859dcea5bff800e579c23bc7a0
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking that basic auth works with password that were hashed using
bcrypt and sha256 to avoid situations like in #579793, with nginx not
being linked against libxcrypt or equivalent
---
 nixos/tests/nginx/auth.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nginx/auth.nix b/nixos/tests/nginx/auth.nix
index 86e3e07d8794..a944b9045af2 100644
--- a/nixos/tests/nginx/auth.nix
+++ b/nixos/tests/nginx/auth.nix
@@ -33,6 +33,14 @@
                 basicAuth.bob = "pwofb";
               };
             };
+            #check if bcrypt and sha libraries work
+            virtualHosts.shaandbcrypt = {
+              basicAuthFile = pkgs.writeText "auth" ''
+                sha512_user:$6$oxg72Ga3kLzkGBi/$d7ZVYYkDwdxqxcLvXAkrFSd4LodKlmgMSLfsPQCrJys2SnC0B6HHNcRs5b.Ik.qXBvlOXfjv6NK7fpacelKdX0
+                bcrypt_user:$2y$05$HPPqMu4asDMqKrtxpzVrye.lOsBMbIQiesOmPwyjXplqfUacakexe
+
+              '';
+            };
           };
       };
   };
@@ -43,7 +51,7 @@
 
     webserver.fail("curl --fail --resolve lockedroot:80:127.0.0.1 http://lockedroot")
     webserver.succeed(
-        "curl --fail --resolve lockedroot:80:127.0.0.1 http://alice:pwofa@lockedroot"
+        "curl --fail --resolve lockedroot:80:127.0.0.1 --user alice:pwofa http://lockedroot"
     )
 
     webserver.succeed("curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir")
@@ -51,7 +59,20 @@
         "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir/sublocation/index.html"
     )
     webserver.succeed(
-        "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://bob:pwofb@lockedsubdir/sublocation/index.html"
+        "curl --fail --resolve lockedsubdir:80:127.0.0.1 --user bob:pwofb http://lockedsubdir/sublocation/index.html"
+    )
+
+    webserver.succeed(
+        "curl --fail --resolve shaandbcrypt:80:127.0.0.1 --user sha512_user:sha512_password http://shaandbcrypt"
+    )
+    webserver.succeed(
+        "curl --fail --resolve shaandbcrypt:80:127.0.0.1 --user bcrypt_user:bcrypt_password http://shaandbcrypt"
+    )
+    webserver.fail(
+        "curl --fail --resolve shaandbcrypt:80:127.0.0.1 --user sha512_user:sha512_wrong_password http://shaandbcrypt"
+    )
+    webserver.fail(
+        "curl --fail --resolve shaandbcrypt:80:127.0.0.1 --user bcrypt_user:bcrypt__wrong_password http://shaandbcrypt"
     )
   '';
 }
