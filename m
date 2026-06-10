From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.overriding: attach fetchgit tests
Date: Wed, 10 Jun 2026 06:07:40 +0000
Message-ID: <530233.patch.52cd75da89af@nixpkgs.nixlore.dev>
In-Reply-To: <530233@nixpkgs.nixlore.dev>
References: <530233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530233/commits/52cd75da89af85a3850f5b32651bc29d24016183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests-fetchgit was implemented in commit 4e37d03ba265
("fetchgit: reference hash from finalAttrs.hash"),
but not attach to tests.overriding,
hence this fix.

(cherry picked from commit c7816616742f057d529e42963e2887115e5c060d)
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
