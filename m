From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Fri, 09 Jan 2026 10:19:51 +0000
Message-ID: <477208.rc2675629439@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2675629439
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -63,8 +64,10 @@ let
>          in
>          if !(lib.isFunction args) && (args ? stdenv) then
>            f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
> +        else if result ? __stdenvPythonCompat then
> +          f.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } args

Didn't spot this earlier, but I believe we should override `f'` here, not `f`.

By overriding `f'`, the result retains this compatibility layer.

```suggestion
          f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } args
```
