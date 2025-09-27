From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 14:57:52 +0000
Message-ID: <438559.rc2384202059@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384202059
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,32 @@ let
> [...]
> +          options = [
> +            "--auto-fix"
> +            # Rule names can currently be looked up here:
> +            # https://github.com/nix-community/nixd/blob/main/libnixf/src/Basic/diagnostic.py
> +            # TODO: Remove the following and fix things.
> +            "--ignore=sema-unused-def-lambda-noarg-formal"
> +            "--ignore=sema-unused-def-lambda-witharg-arg"
> +            "--ignore=sema-unused-def-lambda-witharg-formal"

Some of these may not be fixable in the general case. So it may be misleading to comment with wih "fix and remove".

Sometimes destructured function args are used to validate how the function is used, to enforce a strict signature,\* or even as a more efficient way to validate which attributes an attrset contains. 

_\*So we often want to avoid the `...` spread operator_

E.g.

```nix
validate =
  { foo, bar }@attrs:
  attrs;

strictSig =
  {
    foo,
    bar ? null,
  }@args:
  if args ? bar then
    ...
  else
    ...;
```
