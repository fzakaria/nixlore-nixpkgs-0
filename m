From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sun, 16 Nov 2025 01:23:28 +0000
Message-ID: <461884.c3537287788@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3537287788
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This _appears?_ to be Darwin-specific judging by the fact that this behavior does not occur on Linux, which is even stranger IMO.
> 
> Or maybe this is just a Darwin-specific issue caused by the same root cause as other Linux issues.

I have always tested this with an absolute or relative path, which allowed me to reproduce this on linux with `--eval-system x86_64-linux`. I thought that was not a cross compile? I do have my build vm setup so it can also run/build x86_64-linux via rosetta.

Now I can also reproduce this problem on darwin. That is good, because it should speed up experimentation. My investigation have turned to the way python builds up sys.prefix and sys.executable which are strangely built if $0 is not pointing to an absolute path. I think, but cannot prove yet, that the way we do wrappers somehow interferes with that mechanism.
