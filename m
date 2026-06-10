From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rclone: 1.74.2 -> 1.74.3
Date: Wed, 10 Jun 2026 14:08:51 +0000
Message-ID: <530177.c4671124675@nixpkgs.nixlore.dev>
In-Reply-To: <530177@nixpkgs.nixlore.dev>
References: <530177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530177#issuecomment-4671124675
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530177`
Commit: `45e458ffe2604e33e43027fe32bd88920624ea36`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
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
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.rclone-python
- python314Packages.rclone-python
- resticprofile

  :white_check_mark: 12 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- ludusavi
- prometheus-restic-exporter
- rclone
- redu
- restic
- restic-browser
- restique

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- celeste
- resticprofile

  :white_check_mark: 10 packages built:

- backrest
- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- restique

---

resticprofile
<pre>ok      github.com/creativeprojects/resticprofile/util  0.012s
ok      github.com/creativeprojects/resticprofile/util/collect  0.004s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
                Error Trace:    /build/source/util/maybe/duration_test.go:70
                Error:          Not equal:
                                expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
                                actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
                Test:           TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
                Error Trace:    /build/source/util/maybe/duration_test.go:70
                Error:          Not equal:
                                expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
                                actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
                Test:           TestDurationDecoder/6
FAIL
FAIL    github.com/creativeprojects/resticprofile/util/maybe    0.004s
FAIL</pre>

---

Error logs: `aarch64-linux`

python313Packages.rclone-python
<pre>        file_1_progress = recorder.get_subtask_stats(&quot;progress&quot;, tmp_file_1.name)
        assert len(file_1_progress) &gt; 0
        assert file_1_progress[0] == pytest.approx(0, abs=THRESHOLD)
&gt;       assert file_1_progress[-1] == pytest.approx(1, abs=THRESHOLD)
E       assert 0.7374237804878049 == 1 ± 0.25
E
E         comparison failed
E         Obtained: 0.7374237804878049
E         Expected: 1 ± 0.25

tests/test_copy.py:195: AssertionError
---------------------------- Captured stdout setup -----------------------------
created temporary directory: /build/tmpp6r_ibf_
--------------------------- Captured stdout teardown ---------------------------
Teardown: removed local tmp folder

Teardown: deleting temp remote folder at test_server_s3:testdir/29f082ec-41f0-4204-8e4e-48be525e19f4
=========================== short test summary info ============================
FAILED tests/test_copy.py::test_progress_listener[sync-False] - assert 0.7374237804878049 == 1 ± 0.25
=================== 1 failed, 39 passed in 66.49s (0:01:06) ====================</pre>

python314Packages.rclone-python
<pre>&gt;       assert file_2_progress[-1] == pytest.approx(1, abs=THRESHOLD)
E       assert 0.0 == 1 ± 0.25
E
E         comparison failed
E         Obtained: 0.0
E         Expected: 1 ± 0.25

tests/test_copy.py:201: AssertionError
---------------------------- Captured stdout setup -----------------------------
created temporary directory: /build/tmpbq7vmjp4
----------------------------- Captured stdout call -----------------------------
Copying /build/tmpbq7vmjp4 to af66a4ae-9200-469f-aa5b-86e983c93e8f   ━ 100% … 0…
                                                                            …
--------------------------- Captured stdout teardown ---------------------------
Teardown: removed local tmp folder

Teardown: deleting temp remote folder at test_server_s3:testdir/af66a4ae-9200-469f-aa5b-86e983c93e8f
=========================== short test summary info ============================
FAILED tests/test_copy.py::test_progress_listener[copy-True] - assert 0.0 == 1 ± 0.25
======================== 1 failed, 39 passed in 49.54s =========================</pre>

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.010s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.004s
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
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.004s
FAIL</pre>

---

resticprofile
<pre>r16     0x18815bef8
r17     0x1f58bdd98
r18     0x0
r19     0x0
r20     0x465000
r21     0x105b83ac0
r22     0x16dabc990
r23     0x1f4283760
r24     0x0
r25     0x3d
r26     0x103401f28
r27     0x820
r28     0x1034a3f80
r29     0x16dabc540
lr      0x18815bf1c
sp      0x16dabc530
pc      0x18829178c
fault   0x0
FAIL	github.com/creativeprojects/resticprofile	0.486s
FAIL</pre>
