From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ibus march, mtune
Date: Sun, 18 Jan 2026 23:26:04 +0000
Message-ID: <474411.c3765870250@nixpkgs.nixlore.dev>
In-Reply-To: <474411@nixpkgs.nixlore.dev>
References: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411#issuecomment-3765870250
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same issue and I'm also using a custom `localSystem.gcc.arch = "znver1";` but I don't see what this issue has to do with march/mtune.

`march` and `mtune` are not supposed to affect how software works, except in terms of performance. It will usually cause issues with software that expects too much floating point precision, even though C doesn't guarantee such precision. Such software also tends to fail to build on ARM64, because floating point precision is also lower on that architecture. But otherwise speaking, `march` and `mtune` should not cause any observable effects.

As far as I can see, the error here is the following:
```
install: cannot create regular file '/nix/store/7x9a2vzzx8wzjzkyqnq1nnr65kvscbdn-ibus-1.5.33/lib/python3.13/site-packages/gi/overrides/IBus.py': File exists
```
That is, `ibus` is trying to install a python file that already exists. So the `ibus` build system seems to contain a bug in the `install` rule, probably because it contains a race condition.

A workaround for this might be to set the following flag in the `ibus` derivation:

```Nix
enableParallelInstalling = false;
```
