From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:12:20 +0000
Message-ID: <535825.c4816627951@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816627951
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I think I understand all the moving parts now, and I hope you didn't understand this draft as me being lazy.

So, I'm not a fan of Claude's solution because it keeps the ambiguity about whether `features` can be defined as `{}` or `null` depending on where it is used.

I think it is much cleaner to just state and assume that `features` must exist at all time, and be an attribute set.

Also, I think, the "issue" that was created by my previous PR ought to be legitimate. When using `linuxManualConfig`, nix has no way to know which `features` are actually enabled in the custom config.

I therefore think that what `systemd-boot.nix` is doing is wrong. If `features.efiBootStub` is not defined, it shouldn't just assume it's fine. I think it's much more reasonable to ask users of  `linuxManualConfig` to explicitly specify a `features` set that corresponds to their custom config.

So, instead of making its assertion more lenient, as Claude wanted, I would do the opposite and make it more strict:

```nix
assertion = config.boot.kernelPackages.kernel.features.efiBootStub or false;
```

Then `linuxManualConfig` users would need to specify `features.efiBootStub = true` in their `linuxManualConfig` as I already suggested to @ninelore who first reported the issue.

The only issue is that this would change `26.05` behavior which I think shouldn't happen.

So I propose 2 solutions:
- for `26.05`, use `assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;` to fix both my issue, and the new issue created by my previous PR.
- for `unstable`, use `assertion = config.boot.kernelPackages.kernel.features.efiBootStub or false;` to fully assume the change in expectation from `linuxManualConfig` users.

EDIT:
To be clear, I wouldn't change anything in `kernel.nix` nor `build.nix`.
