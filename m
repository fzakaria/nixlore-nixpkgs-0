From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: fix build
Date: Fri, 15 Aug 2025 06:37:54 +0000
Message-ID: <433909.patch.15efb120d177@nixpkgs.nixlore.dev>
In-Reply-To: <433909@nixpkgs.nixlore.dev>
References: <433909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433909/commits/15efb120d177b04ecfd2e7f9667a4e0535d6913c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is only available on PostgreSQL 18, thus the replace will fail
on anything lower.
---
 pkgs/servers/sql/postgresql/generic.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index de6b2d4e7a02..c22a07129971 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -425,15 +425,16 @@ let
         substituteInPlace "src/Makefile.global.in" --subst-var out
         substituteInPlace "src/common/config_info.c" --subst-var dev
         cat ${./pg_config.env.mk} >> src/common/Makefile
-
-        # This test always fails on hardware with >1 NUMA node: the sysfs
-        # dirs providing information about the topology are hidden in the sandbox,
-        # so postgres assumes there's only a single node `0`. However,
-        # the test checks on which NUMA nodes the allocated pages are which is >1
-        # on such hardware. This in turn triggers a safeguard in the view
-        # which breaks the test.
-        # Manual tests confirm that the testcase behaves properly outside of the
-        # Nix sandbox.
+      ''
+      # This test always fails on hardware with >1 NUMA node: the sysfs
+      # dirs providing information about the topology are hidden in the sandbox,
+      # so postgres assumes there's only a single node `0`. However,
+      # the test checks on which NUMA nodes the allocated pages are which is >1
+      # on such hardware. This in turn triggers a safeguard in the view
+      # which breaks the test.
+      # Manual tests confirm that the testcase behaves properly outside of the
+      # Nix sandbox.
+      + lib.optionalString (atLeast "18") ''
         substituteInPlace src/test/regress/parallel_schedule \
           --replace-fail numa ""
       ''
