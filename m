From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 06:04:20 +0000
Message-ID: <524323.c4540857352@nixpkgs.nixlore.dev>
In-Reply-To: <524323@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#issuecomment-4540857352
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524323`
Commit: `6ddc8f4cac987262aa16539578f618a3bd818191`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- celeste
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- resticprofile

  :white_check_mark: 6 packages built:

- backrest
- git-annex-remote-rclone
- prometheus-restic-exporter
- redu
- restic
- restique

---

rclone
<pre>gzipping man pages under /nix/store/1i3mwnw32mpjnxiyyvrdvjnd6r7h0pnl-rclone-1.74.2-man/share/man/
patching script interpreter paths in /nix/store/1i3mwnw32mpjnxiyyvrdvjnd6r7h0pnl-rclone-1.74.2-man
making symlink relative: /nix/store/9410l2mx63lqlv0p2z66lixsl4pi7v6j-rclone-1.74.2/bin/mount.rclone
making symlink relative: /nix/store/9410l2mx63lqlv0p2z66lixsl4pi7v6j-rclone-1.74.2/bin/rclonefs
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.74.2 in the output of the command /nix/store/9410l2mx63lqlv0p2z66lixsl4pi7v6j-rclone-1.74.2/bin/rclone version
2026/05/24 16:07:32 ERROR Couldn&#x27;t find configuration directory nor home directory: exec: &quot;sh&quot;: executable file not found in $PATH
2026/05/24 16:07:32 ERROR Defaulting to storing config in current directory.
2026/05/24 16:07:32 ERROR Use --config flag to workaround.
rclone v1.74.2
- os/version: darwin (64 bit)
- os/kernel: 25.3.0 (arm64)
- os/type: darwin
- os/arch: arm64 (ARMv8 compatible)
- go/version: go1.26.3
- go/linking: dynamic
- go/tags: cmount
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.347s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.314s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/nix/var/nix/builds/nix-38546-3996336452/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/nix/var/nix/builds/nix-38546-3996336452/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.310s
FAIL</pre>
