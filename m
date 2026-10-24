From: "ClemensB" <ClemensB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/calibre-server: fix `basicAuth` test
Date: Sat, 24 Oct 2026 14:39:23 +0000
Message-ID: <560965.r5638625947@nixpkgs.nixlore.dev>
In-Reply-To: <560965@nixpkgs.nixlore.dev>
References: <560965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560965#pullrequestreview-5638625947
X-GitHub-Login: ClemensB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux against master (960e7f4ce972, calibre 9.16.0):

- Without this PR, `nixosTests.calibre-server.basicAuth` fails: `curl --fail http://127.0.0.1:8888` unexpectedly succeeds.
- With this PR, it passes.
- I also checked that the new assertion fails for the right reason. With basic auth enabled, `/opds` answers 401 and `/` answers 200, which matches kovidgoyal/calibre@65cc790 (`index` became `auth_required=False`).

Non-blocking: `fail("curl --fail …/opds")` would also pass on a 404. Asserting the status code would pin it down:

```python
succeed("test $(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8888/opds) = 401")
```

(I used Claude Code (Claude Opus 5.5) to run these checks and draft this comment; I reviewed both.)

Reviewed-by: ClemensB <ClemensB@users.noreply.github.com>
