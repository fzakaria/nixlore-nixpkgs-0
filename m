From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 11:48:38 +0000
Message-ID: <438558.rc2313737557@nixpkgs.nixlore.dev>
In-Reply-To: <438558.patch.98a230315345@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev> <438558.patch.98a230315345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#discussion_r2313737557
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
> +  checkHeadError =
> +    loc: descr: checkedAndMerged:
> +    if checkedAndMerged.headError or null != null then
> +      throw "A definition for option `${showOption loc}' is not of type `${descr}'. TypeError: ${checkedAndMerged.headError.message}"

This has a fictional identifier "TypeError", which could be confusing.
Given the current way we write the message string in `checkDefsForError`, I think this looks best.

```suggestion
      throw "A definition for option `${showOption loc}' is not of type `${descr}'. ${checkedAndMerged.headError.message}"
```
