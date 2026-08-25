From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3.tests.test-packageOverrides: also check python.pkgs.python
Date: Tue, 25 Aug 2026 00:00:50 +0000
Message-ID: <556255.patch.c98a3ab455ce@nixpkgs.nixlore.dev>
In-Reply-To: <556255@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255/commits/c98a3ab455cea463dc5fffcd2d43470a7aff96b1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 785c9befb97b..7d28ccc1a6eb 100644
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
