From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.tests.test-overrideScope: also test ps.python.pkgs
Date: Tue, 25 Aug 2026 00:00:49 +0000
Message-ID: <556255.patch.e72cce0f3918@nixpkgs.nixlore.dev>
In-Reply-To: <556255@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255/commits/e72cce0f39185a6221023b2d64d95ddf26f74261
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 16e3818a08ef..785c9befb97b 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -216,7 +216,13 @@ let
             myPackages = python.pkgs.overrideScope extension;
           in
           assert myPackages.foobar == myPackages.numpy;
-          myPackages.python.withPackages (ps: with ps; [ foobar ]);
+          assert myPackages.python.pkgs.foobar == myPackages.numpy;
+          myPackages.python.withPackages (
+            ps: with ps; [
+              foobar
+              ps.python.pkgs.foobar
+            ]
+          );
         #
         # Have to skip prebuilt python as it's not present in top-level
         # `pkgs` as an attribute.
