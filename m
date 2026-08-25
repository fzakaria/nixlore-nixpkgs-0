From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.tests.test-overrideScope: reenable
Date: Tue, 25 Aug 2026 00:00:48 +0000
Message-ID: <556255.patch.7b119d12041a@nixpkgs.nixlore.dev>
In-Reply-To: <556255@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255/commits/7b119d12041a5c9a0a3d3e67eb3ec19fdc559267
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 30920e4b8154..16e3818a08ef 100644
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
