From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 14:39:14 +0000
Message-ID: <443122.c3316036872@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3316036872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s just a matter of writing version = "${kernel.version}-1.2.3"; instead of version = "1.2.3";, right?

OTOH it's already inconsistent whether to do `${kernel.version}-1.2.3` or `1.2.3-${kernel.version}`:

```
$ rg '\-\$\{kernel.version' pkgs/os-specific/linux | wc -l
50
$ rg "kernel.version}-" pkgs/os-specific/linux|wc -l
19
```

> (I am also not sure how much it really matters to have the kernel version in the store path, if it causes issues, since it’s in the attribute path anyway. I suppose it is convenient when scanning over paths.)

I think convenience is actually relevant (I mean, we also have this for e.g. Python, no?)
