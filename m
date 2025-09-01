From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 13:42:42 +0000
Message-ID: <438558.rc2314003549@nixpkgs.nixlore.dev>
In-Reply-To: <438558.rc2313795763@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev> <438558.rc2313795763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#discussion_r2314003549
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -106,6 +106,14 @@ let
>      in
>      if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;
>  
> +  # Compat helper for merge to safely access the .value of merge.v2

Ok, did some more analysis and I think we should consider this to be two problems at once, the combination of which allowed this to go undetected for a while.
Both should be solved.

- `either` had a magical last case that just returned an unchecked value. This seems very wrong to me, and we don't do this in v2. We should probably dig into its history but it seems like a fair assumption that it should throw an error there, and that error should include something about wrong use of the type interface.

- `freeformType` didn't `check` or check `headError`

I've started an alternate fix in https://github.com/NixOS/nixpkgs/pull/439189 with fewer workarounds. Ideally all workarounds are easy to clean up and we don't add workarounds that other code may accidentally start to rely on.
Both PRs need more tests at the moment :)
