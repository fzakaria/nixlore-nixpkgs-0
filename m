From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Wed, 18 Feb 2026 08:38:28 +0000
Message-ID: <491217.c3919440740@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3919440740
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, those were incredibly good instructions. It was all going well until:

> (this should fail with the same error as the sandbox build)

This did in fact not fail! —

```
...
  Skipped should_not_delay_if_unset [1 ms]
  Skipped should_not_delay_unrelated_key [1 ms]
  Skipped should_not_extend_basekey_delay [1 ms]
should_wait_for_existing: OneTimeSetUp: Not supported on MacOsX
NUnit Adapter 3.17.0.0: Test execution complete
  Skipped should_wait_for_existing [1 ms]

Test Run Successful.
Total tests: 560
     Passed: 521
    Skipped: 39
 Total time: 41.3420 Seconds
```

My system-wide default sandbox is "true", which I think means strict, so when I had run the `nix build ... --rebuild` command, it failed with the following:
```
error: derivation '/nix/store/h57v2wfcsfh9grb69vhvdri3gjiqgv3z-sonarr-4.0.16.2944.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
so I re-ran with `--option sandbox relaxed`, and that was how I got the log and extracted the sandbox profile, which is attached below.

[sb-profile.txt](https://github.com/user-attachments/files/25385592/sb-profile.txt)

My nixpkgs commit is `30848ad902221d64cc819767685a1fdfd7f94e9d`, from `master` yesterday.
