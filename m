From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3.tests.test-packageOverrides: also check python.pkgs.python
Date: Thu, 26 Nov 2026 08:57:15 +0000
Message-ID: <593501.patch.1a7910b50867@nixpkgs.nixlore.dev>
In-Reply-To: <593501@nixpkgs.nixlore.dev>
References: <593501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593501/commits/1a7910b50867ca63c0c5a868cd5179578d60d2b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c98a3ab455cea463dc5fffcd2d43470a7aff96b1)
---
 pkgs/development/interpreters/python/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 80623bd0b68a..298efc4faab9 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -210,6 +210,10 @@ let
               self;
           in
           assert myPython.pkgs.foobar == myPython.pkgs.numpy;
+          assert myPython.pkgs.python.pkgs.foobar == myPython.pkgs.numpy;
+          assert
+            myPython.pkgs.python.withPackages (ps: with ps; [ foobar ])
+            == myPython.withPackages (ps: with ps; [ numpy ]);
           myPython.withPackages (ps: with ps; [ foobar ]);
         test-overrideScope =
           let
