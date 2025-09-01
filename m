From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: interrupt test fails on x86_64-linux some of the time
Date: Mon, 01 Sep 2025 21:08:20 +0000
Message-ID: <439193.c3243257231@nixpkgs.nixlore.dev>
In-Reply-To: <439193@nixpkgs.nixlore.dev>
References: <439193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439193#issuecomment-3243257231
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~At least https://cache.nixos.org/log/mhgsbk0ackq6xi5fx6c77zhwp24978vc-bmake-20250707.drv (recent successful `master` build) does contain it: `bmake[1]: /build/bmake/unit-tests/Makefile:538: warning: Skipping broken tests: directive-export directive-export-gmake opt-keep-going-indirect varmod-localtime`. Odd.~~

UPDATE: ah, no I can't read. The log has it and yet fails the test:

```
$ nix log /nix/store/gdr231ibmq1a7w5zvhdg646qzh868366-bmake-20250804.drv |& fgrep -i interr
bmake[1]: /build/bmake/unit-tests/Makefile:539: warning: Skipping broken tests: directive-export directive-export-gmake interrupt interrupt-compat opt-keep-going-indirect varmod-localtime
#      test  cmd-interrupt
#      test  deptgt-interrupt
--- /build/bmake/unit-tests/cmd-interrupt.exp   2024-07-22 03:09:58.000000000 +0000
+++ cmd-interrupt.out   2025-09-01 21:04:40.204208260 +0000
 interrupt-phony: ok
 > cmd-interrupt-precious
 interrupt-precious: ok
-interrupt-compat expected-fail
+interrupt-compat unexpected-ok
Failed tests: cmd-interrupt
```
