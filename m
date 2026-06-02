From: "cniry" <cniry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: resticprofile
Date: Tue, 02 Jun 2026 14:23:41 +0000
Message-ID: <502783.c4603368938@nixpkgs.nixlore.dev>
In-Reply-To: <502783@nixpkgs.nixlore.dev>
References: <502783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502783#issuecomment-4603368938
X-GitHub-Login: cniry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the `resticprofile-0.31.0` build failure on NixOS 26.05 while upgrading from 25.11 to 26.05.

Command:

```text
nixos-rebuild switch --upgrade --show-trace
```

The failure happens during `checkPhase`.

On one run, the failure was in timing-sensitive shell tests:

```text
--- FAIL: TestSummaryDurationSignalledCommand
Error: "1522" is not less than "1500"

--- FAIL: TestSummaryDurationCommand
Error: "1513" is not less than "1500"

--- FAIL: TestInterruptShellCommand
Error: An error is expected but got nil.
```

On another run, it failed differently, this time in `util/maybe`:

```text
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        Error: Not equal:
            expected: *errors.errorString(&errors.errorString{s:"time: invalid duration \"ns\""})
            actual  : *time.parseDurationError(&time.parseDurationError{message:"invalid duration", value:"ns"})

    --- FAIL: TestDurationDecoder/6 (0.00s)
        Error: Not equal:
            expected: *errors.errorString(&errors.errorString{s:"time: invalid duration \"invalid\""})
            actual  : *time.parseDurationError(&time.parseDurationError{message:"invalid duration", value:"invalid"})
```

The build also tries to build/check OS-specific packages that have no Go files on Linux:

```text
github.com/creativeprojects/resticprofile/darwin: build constraints exclude all Go files
github.com/creativeprojects/resticprofile/schtasks: build constraints exclude all Go files
```

So there seem to be multiple check-phase issues:

1. timing-sensitive/flaky shell tests;
2. `TestDurationDecoder` expecting an exact old error type/string from `time.ParseDuration`;
3. OS-specific packages included in build/check on Linux.

A local workaround is:

```nix
nixpkgs.overlays = [
  (final: prev: {
    resticprofile = prev.resticprofile.overrideAttrs (old: {
      doCheck = false;
    });
  })
];
```


Notify maintainers
@TomaSajt
