From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Fri, 11 Sep 2026 06:21:48 +0000
Message-ID: <548621.c5630363835@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#issuecomment-5630363835
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why that would be the case (and staring at the trace for a bit didn't help), but indeed it is. Reverted in [86b171d](https://github.com/NixOS/nixpkgs/commit/86b171da65ed22dccd71f0bccc021270d9029ea7), thanks for reporting.

Could it be because right hand side evaluates unconditionally in `null = rhs` form?

```
nix-repl> { null = throw 42; }
error:
       … while calling the 'throw' builtin
```
