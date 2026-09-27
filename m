From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Sun, 27 Sep 2026 06:53:09 +0000
Message-ID: <527897.c5853548221@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-5853548221
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's interesting, cuz between versions the failing test didn't change (radically?):
```diff
--- /tmp/goredo/goredo-2.6.0/t/apenwarr/wrapper.rc      2023-12-19 16:26:00.000000000 +0200
+++ /tmp/goredo/goredo-2.10.0/t/apenwarr/wrapper.rc     1981-01-01 03:00:00.000000000 +0300
@@ -6,7 +6,7 @@
 testdir=`dirname $0`/apenwarr/$testname
 cd $testdir
 testdir=`pwd`
-export REDO_TOP_DIR="$testdir" REDO_NO_PROGRESS=1
+export REDO_NO_PROGRESS=1
 test_description="none"
 . $SHARNESS_TEST_SRCDIR/sharness.sh
 cd $testdir
```
```console
$ diff -u -r /tmp/goredo/goredo-2.6.0/t/apenwarr/105-sympath /tmp/goredo/goredo-2.10.0/t/apenwarr/105-sympath/  -s
Files /tmp/goredo/goredo-2.6.0/t/apenwarr/105-sympath/.gitignore and /tmp/goredo/goredo-2.10.0/t/apenwarr/105-sympath/.gitignore are identical
Files /tmp/goredo/goredo-2.6.0/t/apenwarr/105-sympath/all.do and /tmp/goredo/goredo-2.10.0/t/apenwarr/105-sympath/all.do are identical
Files /tmp/goredo/goredo-2.6.0/t/apenwarr/105-sympath/clean.do and /tmp/goredo/goredo-2.10.0/t/apenwarr/105-sympath/clean.do are identical
Files /tmp/goredo/goredo-2.6.0/t/apenwarr/105-sympath/default.dyn.do and /tmp/goredo/goredo-2.10.0/t/apenwarr/105-sympath/default.dyn.do are identical
```
