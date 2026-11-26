From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.tests.test-overrideScope: reenable
Date: Thu, 26 Nov 2026 08:57:13 +0000
Message-ID: <593501.patch.1fa9c899f44d@nixpkgs.nixlore.dev>
In-Reply-To: <593501@nixpkgs.nixlore.dev>
References: <593501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593501/commits/1fa9c899f44d7978c625f9b0bfa4a83d485ddc6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b119d12041a5c9a0a3d3e67eb3ec19fdc559267)
---
 pkgs/development/interpreters/python/tests.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index fd0d21577379..b82e2febb19c 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -211,10 +211,12 @@ let
           in
           assert myPython.pkgs.foobar == myPython.pkgs.numpy;
           myPython.withPackages (ps: with ps; [ foobar ]);
-        # overrideScope is broken currently
-        # test-overrideScope = let
-        #  myPackages = python.pkgs.overrideScope extension;
-        # in assert myPackages.foobar == myPackages.numpy; myPackages.python.withPackages(ps: with ps; [ foobar ]);
+        test-overrideScope =
+          let
+            myPackages = python.pkgs.overrideScope extension;
+          in
+          assert myPackages.foobar == myPackages.numpy;
+          myPackages.python.withPackages (ps: with ps; [ foobar ]);
         #
         # Have to skip prebuilt python as it's not present in top-level
         # `pkgs` as an attribute.
