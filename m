From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: fix build on darwin
Date: Sat, 08 Nov 2025 01:08:17 +0000
Message-ID: <457787.c3505532440@nixpkgs.nixlore.dev>
In-Reply-To: <457787@nixpkgs.nixlore.dev>
References: <457787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457787#issuecomment-3505532440
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that without this patch, the package fails on community builder machine.

```
       > ok       github.com/garethgeorge/backrest/internal/oplog/storetests      1.050s
       > ok       github.com/garethgeorge/backrest/internal/orchestrator  3.307s
       > ok       github.com/garethgeorge/backrest/internal/orchestrator/repo     12.910s
       > ok      github.com/garethgeorge/backrest/internal/orchestrator/tasks    0.640s
       > ok       github.com/garethgeorge/backrest/internal/protoutil     0.183s
       > ok       github.com/garethgeorge/backrest/internal/queue 3.138s
       > ok       github.com/garethgeorge/backrest/internal/resticinstaller       0.148s
       > ok       github.com/garethgeorge/backrest/pkg/restic     9.851s
       > --- FAIL: TestFirstRun (2.62s)
       >     first_run_test.go:48: failed to listen: listen tcp :0: bind: operation not permitted
       > FAIL
       > FAIL        github.com/garethgeorge/backrest/test/e2e       2.819s
       > FAIL
```

---

Note that this is not universal to `sandbox`: I am NOT able to reproduce the same failure on a different machine. And also - the same error can be reproduced on the community builder machine without sandbox enabled. So it's something about a particular machine / account configuration than about sandbox.

Code wise the PR is ready to merge. Could you please update the commit message to reflect the above? Thanks.
