From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Mon, 02 Nov 2026 04:11:45 +0000
Message-ID: <581958.r5732009880@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#pullrequestreview-5732009880
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```nix
    # The package test fails on Darwin with this error, even though the build succeeds:
    # libc++abi: terminating due to uncaught exception of type std::__1::system_error: mutex lock failed: Invalid argument
```

I checked the `magika-cli` part of this PR. The failed test now passes on [GHA](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/41385933679/job/125086679263). 👍 

```
  Image: macos-26-arm64
  Version: 20261026.0455.2
```

```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.1.0 in the output of the command /nix/store/mdgjplbjjjcbdqfax8j1894sn4rphyn9-magika-cli-1.1.0/bin/magika --version
magika 1.1.0 standard_v3_3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
building '/nix/store/j9klwsd77aj85pl9hwg2cymv84wv8k9p-actual.drv'...
building '/nix/store/7693sdh6k6x3jx78imxllqw7gxz5iqqi-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong.drv'...
Checking:
magika detects the correct language from content even when the file extension is wrong
expected /nix/store/cvqm9pvsbk263h03rac5gpnfnqw5ds8v-expected and actual /nix/store/hjq8fjk8njrqg85w1g3kz1nf8m49a25h-actual match.
OK
/nix/store/ggkn74mg60dcaqda453a5kwqqd5nr0dn-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
