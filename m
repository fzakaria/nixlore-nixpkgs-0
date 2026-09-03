From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Thu, 03 Sep 2026 19:29:07 +0000
Message-ID: <538986.c5531012689@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5531012689
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was on a Zen3 CPU. It does pass for me on a Zen5 CPU.

Thanks. Could you try rebuilding on the Zen 3 machine with `enableParallelChecking = false`? The five CTest suites normally run concurrently and use shared mutable paths under `test/tmp`, so a serial run would help distinguish a test race from a CPU-dependent issue. If it still fails, could you share the full output from `bugfixTests`, `tiffTests`, and `regressionTests`?
