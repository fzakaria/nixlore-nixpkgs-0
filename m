From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: 18beta1 -> 18beta2
Date: Sat, 19 Jul 2025 08:55:49 +0000
Message-ID: <426118.c3092187324@nixpkgs.nixlore.dev>
In-Reply-To: <426118@nixpkgs.nixlore.dev>
References: <426118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426118#issuecomment-3092187324
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bad news, I get the exact same error as before (drv `/nix/store/s75y68716v322smx6h6kkk07vbcayc6q-postgresql-18beta2.drv` from rev 4aef18242421ece7bd2b3b0b4e22654302f86006):

```
diff -U3 /build/source/src/test/regress/expected/numa.out /build/source/src/test/regress/results/numa.out
--- /build/source/src/test/regress/expected/numa.out	1970-01-01 00:00:01.000000000 +0000
+++ /build/source/src/test/regress/results/numa.out	2025-07-19 08:44:02.793368816 +0000
@@ -6,8 +6,4 @@
 -- switch to superuser
 \c -
 SELECT COUNT(*) >= 0 AS ok FROM pg_shmem_allocations_numa;
- ok 
-----
- t
-(1 row)
-
+ERROR:  invalid NUMA node id outside of allowed range [0, 0]: 1

```

Can you maybe point me to the upstream discussion? I have to admit that I haven't really followed developments there.

EDIT: oh and I'll prepare a PR later for this. I have access to hardware to reproduce, so checking that I didn't mess the fix up, is trivial for me.
