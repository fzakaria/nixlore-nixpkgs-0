From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 12 Jan 2026 16:28:31 +0000
Message-ID: <477208.rc2683014676@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2676315707@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2676315707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2683014676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;

Clever. I think with your approach of checking equality in the compat layer, we can have our cake and eat it; i.e., avoid stack overflow _and_ print the warning just based on `result ? __stdenvPythonCompat`, even when stdenv is initially equal.

Something like:

```nix
if !(lib.isFunction args) && (args ? stdenv) then
  f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
else if result ? __stdenvPythonCompat then
  if result.__stdenvPythonCompat != result.stdenv then
    f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } args
  else
    applyMsgStdenvArg result
else
  result
```

---

That has some disadvantages though;
- the warning is pulled back up in the initially equal case, negating your "push down to `stdenv` attr" commit.
- the nested `if` conditions and repeated `else result` branches are a bit messy
- it may print the warning twice in the initially non-equal case

But it has the advantage of printing the "don't override `stdenv` like this" warning, even when the user does a _redundant_ `stdenv` override.
