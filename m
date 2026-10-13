From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Tue, 13 Oct 2026 21:11:30 +0000
Message-ID: <573303.c6155280640@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#issuecomment-6155280640
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pycec should also gain a pythonImportsCheck or another test to verify this ideally.

`pycec` already has a `pythonImportsCheck` for `cec`, but I added a new test that reproduces the error. Specifically, it only happens when importing cec implicitly through propagated build inputs.

> I have no idea why instead of using out it's using dev.

I'm not really sure why it defaults to `dev` instead of `out`, but I noticed we can can explicitly select the output we want when wrapping `libcec` as a python module in: https://github.com/NixOS/nixpkgs/blob/0f8f3a5d73247cfe9d5df0861c9307e7ee5b34bb/pkgs/top-level/python-packages.nix#L9635-L9640

Installing library files to`$out` was already sufficient to fix the propagated build input problem (I verified this with new the test I added to `pycec`), but I decided to also included some changes to split out python files, and specifically wrap the new `python` output instead (like what's done for `libxslt`).

```nix
  libcec =
    (toPythonModule (
      pkgs.libcec.override {
        python3 = python;
        pythonSupport = true;
      }
    )).python;
```
