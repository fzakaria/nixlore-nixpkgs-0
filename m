From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postgresql: return wrapper from `withoutJIT` passthru
Date: Thu, 02 Jul 2026 10:32:37 +0000
Message-ID: <537761.patch.26830a86ca63@nixpkgs.nixlore.dev>
In-Reply-To: <537761@nixpkgs.nixlore.dev>
References: <537761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537761/commits/26830a86ca63a39c8cbd73c7de45f3e0f7950c9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, we would return:
- The postgresql derivation itself from `postgresql.withoutJIT`,
- A wrapper without any extensions at all, from
`postgresql_jit.withoutJIT`.

This changes makes it that every call to `.withJIT` and `.withoutJIT`
returns a wrapper and never the base derivation. More consistent and
easier to reason about.

(cherry picked from commit 5cf857ed827857ee6ade47a759985fd8dbc83ad7)
---
 pkgs/servers/sql/postgresql/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5b4b355c80f4..ad3b692bbea8 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -561,7 +561,7 @@ let
           psqlSchema = lib.versions.major version;
 
           withJIT = if jitSupport then this.withPackages (_: [ this.jit ]) else null;
-          withoutJIT = this;
+          withoutJIT = this.withPackages (_: [ ]);
 
           pkgs =
             let
