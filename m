From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rclone: 1.75.0 -> 1.75.1
Date: Sun, 06 Sep 2026 16:03:45 +0000
Message-ID: <560320.r5125877532@nixpkgs.nixlore.dev>
In-Reply-To: <560320@nixpkgs.nixlore.dev>
References: <560320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560320#pullrequestreview-5125877532
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the resticprofile build failure does not seem to be new, I saw the same one on Hydra.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560320 --additional-package rclone.tests`
Commit: `4e464867df1ac4e8675f33db5a2d0565d0e3fd4a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone (rclone.tests.librclone)
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- restic-browser
- restique

---

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.019s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.003s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.003s
FAIL</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
