From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql.withPackages: expose tests passthru
Date: Sun, 12 Jul 2026 20:11:41 +0000
Message-ID: <541173.patch.895db8b60892@nixpkgs.nixlore.dev>
In-Reply-To: <541173@nixpkgs.nixlore.dev>
References: <541173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541173/commits/895db8b608929bba887291b5e6978ee063b32d28
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running tests for example on `orioledb`, which is not only a
`postgresql` package, but wrapped with an extension.
---
 pkgs/servers/sql/postgresql/wrapper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index c2a44ca46ce0..dbdfb136a2b5 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -64,6 +64,11 @@ buildEnv (finalAttrs: {
       };
     };
 
+    tests = lib.mapAttrs (
+      _: test:
+      if test.passthru or { } ? "override" then test.passthru.override finalAttrs.finalPackage else test
+    ) postgresql.tests;
+
     withJIT = recurse (_: installedExtensions ++ [ postgresql.jit ]);
     withoutJIT = recurse (_: lib.remove postgresql.jit installedExtensions);
 
