From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nodejs_22: 22.23.0 -> 22.24.0
Date: Thu, 10 Dec 2026 10:09:35 +0000
Message-ID: <599766.c7582480875@nixpkgs.nixlore.dev>
In-Reply-To: <599766@nixpkgs.nixlore.dev>
References: <599766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599766#issuecomment-7582480875
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210100935.sMtMLQL5N05uPGfPe2DsQD117kQqGXd33yeRnC9P-iE@z>

Sorry, but this doesn't build. I'm reverting this, as it also blocks the channel because of `nixosTests.gitlab`.

```
not ok 4528 sequential/test-performance-eventloopdelay
  ---
  duration_ms: 7210.09300
  severity: fail
  exitcode: 1
  stack: |-
    node:internal/assert/utils:77
        throw err;
        ^

    AssertionError [ERR_ASSERTION]: The expression evaluated to a falsy value:

      assert(histogram.min > 0)

        at Timeout.spinAWhile [as _onTimeout] (/build/node-v22.24.0/test/sequential/test-performance-eventloopdelay.js:70:7)
        at listOnTimeout (node:internal/timers:585:17)
        at process.processTimers (node:internal/timers:521:7) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: false,
      expected: true,
      operator: '==',
      diff: 'simple'
    }

    Node.js v22.24.0
  ...
```
