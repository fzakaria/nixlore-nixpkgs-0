From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.overriding: attach fetchgit tests
Date: Sat, 06 Jun 2026 07:08:22 +0000
Message-ID: <528679.patch.c7816616742f@nixpkgs.nixlore.dev>
In-Reply-To: <528679@nixpkgs.nixlore.dev>
References: <528679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528679/commits/c7816616742f057d529e42963e2887115e5c060d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests-fetchgit was implemented in commit 4e37d03ba265
("fetchgit: reference hash from finalAttrs.hash"),
but not attach to tests.overriding,
hence this fix.
---
 pkgs/test/overriding.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 5e6fe09b7890..4f3f6cd0245e 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -8,6 +8,7 @@ let
   tests =
     tests-stdenv
     // test-extendMkDerivation
+    // tests-fetchgit
     // tests-fetchhg
     // tests-fetchurl
     // tests-go
