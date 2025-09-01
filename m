From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 09:33:39 +0000
Message-ID: <438558.c3241614341@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3241614341
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I found that just doing 2. should be sufficient. 

Doing something like `if merge ? v2 then declaredConfig._module.freeformType.merge.v2 { loc defs } else ...` would still use merge.v1 in most cases. because `nullOr`, and other types have not been migrated yet.

The core of the issue is, that the compat `merge` allows access to value unchecked.
Which should be fixed now.
I added `headError.fallback` not sure if thats the right place. But we also dont allow it in `checkedAndMerged` directly.
Because we started strict there and require it to be nested in some of the reserved attributes.
