From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.tests.test-overrideScope: also test ps.python.pkgs
Date: Thu, 26 Nov 2026 08:57:14 +0000
Message-ID: <593501.patch.7881be96f483@nixpkgs.nixlore.dev>
In-Reply-To: <593501@nixpkgs.nixlore.dev>
References: <593501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593501/commits/7881be96f48321233c6dcb39b379a0b33322371a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e72cce0f39185a6221023b2d64d95ddf26f74261)
---
 pkgs/development/interpreters/python/tests.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index b82e2febb19c..80623bd0b68a 100644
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
