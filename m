From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Tue, 13 Jan 2026 01:09:54 +0000
Message-ID: <477208.rc2684448738@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2676315707@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2676315707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2684448738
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

> * it may print the warning twice in the initially non-equal case

That can be solved by deferring the warning until `result ? __stdenvPythonCompat && result.__stdenvPythonCompat == stdenv`:

```nix
if !(lib.isFunction args) && (args ? stdenv) then
  f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
else if result ? __stdenvPythonCompat then
  if result.__stdenvPythonCompat != result.stdenv then
    f'.override { stdenv = result.__stdenvPythonCompat; } args
  else
    applyMsgStdenvArg result
else
  result
```
