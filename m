From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 08:20:40 +0000
Message-ID: <438558.c3241361519@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3241361519
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The root cause is still the freeform logic continuing despite `headError != null`, right?
> Could we move this check to evalModules/freeform? Then we can

Okay i'll summarize the TODOs for a proper fix:

1. Calling `declaredConfig._module.freeformType.merge prefix defs`
Should be changed to:

```nix
type.merge.v2 { ... }
```

2. We should fix the way we implemented backwards compat. calling v2 and returning .value might be subideal.
3. We should also migrate nullOr to use merge.v2 seems I missed that it was a composed type in the original PR.
