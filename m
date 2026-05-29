From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3: Move hooks defenitions to python-packages.nix
Date: Fri, 29 May 2026 16:47:04 +0000
Message-ID: <525245.rc3325742731@nixpkgs.nixlore.dev>
In-Reply-To: <525245.rc3323082835@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev> <525245.rc3323082835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245#discussion_r3325742731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -11,7 +11,10 @@ makePythonHook {
>    substitutions.sitePackages = python.sitePackages;
>    substitutions.executable = python.interpreter;
>    substitutions.python = python.pythonOnBuildForHost;
> -  substitutions.pythonHost = python;
> +  # TODO(@doronbehar) This should have been python.pythonOnHostForHost - the
> +  # same way it works in ..//lua-5/wrap-lua.nix, but from some reason it
> +  # doesn't work.
> +  substitutions.pythonHost = python.pythonOnTargetForTarget;

When this PR is merged to branch `master`, I ran:

```
nix-diff $(nix eval --raw -f. samba.drvPath) $(nix eval --raw github:NixOS/nixpkgs\#samba.drvPath)
nix-diff $(nix eval --raw -f. python3Packages.wrapPython.drvPath) $(nix eval --raw github:NixOS/nixpkgs\#python3Packages.wrapPython.drvPath)
```

And got:

```
The derivations are identical.
The derivations are identical.
```

So the errors are not due to `wrapPython`. Here's an example diff: With this PR, `nix eval --raw -f. gopass.drvPath --show-trace` fails:

```
       error: Refusing to evaluate package 'python-2.7.18.12' in /home/doron/repos/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:406 because it is marked as insecure
```

And it is related to `resholve`. I will in to it more tomorrow. You are certainly correct this change should cause a small or no rebuilds at all, and should target branch `master`.
