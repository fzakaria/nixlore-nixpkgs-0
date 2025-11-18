From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Tue, 18 Nov 2025 19:07:22 +0000
Message-ID: <461884.c3549161884@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3549161884
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinda Indeed, setting this rosetta setting fixes the problem for me

That is I set this for my linux vm:

```nix
boot.binfmt.registrations.rosetta.preserveArgvZero = lib.mkForce true;
```

After applying this, I can no longer reproduce

```sh
# on vm with rosetta support and 
$ nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.requests ])' --eval-system x86_64-linux
$ result/bin/python -c "import requests
```

Interesting enough, this is without the patch from @qbisi (at least the way it is merged, it should not be part of unstable yet, which m linux vm is based on)

@spinda Now how do we get this fix into nixpkgs? I have not delved into these kinds of settings before. Especially I am not sure about the support policy for nixpkgs on darwin, do we actually still support older versions than MacOS 14?
