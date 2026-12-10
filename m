From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pappl: fix CVE-2026-144438; 1.4.12 -> 1.4.13 & enable Darwin
Date: Thu, 10 Dec 2026 13:56:59 +0000
Message-ID: <599528.r6281187648@nixpkgs.nixlore.dev>
In-Reply-To: <599528@nixpkgs.nixlore.dev>
References: <599528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599528#pullrequestreview-6281187648
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`, and test suite passed.

```bash
❯ grep -iE 'PASS|FAIL' logs/pappl-aarch64-darwin.log | tail -5
pwg-raster: Print-Job(monochrome): PASS (job-id=393697)
pwg-raster: Get-Job-Attributes(job-id=393697): PASS (job-state=9)
PASSED: 9 of 9 output file(s), 14.5MB
```

`pappl-makeresheader` works:

```bash
❯ R=results/pappl-aarch64-darwin

```

```bash
❯ printf 'hello\n' > /tmp/t.txt && $R/bin/pappl-makeresheader /tmp/t.txt
/* /tmp/t.txt */
static const char * const t_txt =
"hello\n"
;
```

`lipo` binary showed `arm64`:

```bash

❯ lipo -archs $R/lib/libpappl.1.dylib
arm64
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
