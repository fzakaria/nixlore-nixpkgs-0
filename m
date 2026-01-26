From: "TheDSCPL" <TheDSCPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.17 -> 2.1.19
Date: Mon, 26 Jan 2026 09:29:15 +0000
Message-ID: <483708.c3798633521@nixpkgs.nixlore.dev>
In-Reply-To: <483708@nixpkgs.nixlore.dev>
References: <483708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483708#issuecomment-3798633521
X-GitHub-Login: TheDSCPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TLDR:** How did you run the updater? I update my packages manually (e.g.: Discord) when I need the most recent version, but nixpkgs's master branch doesn't have it yet, so I'd love to know how to update claude-code too.

<hr/>

I tried installing version 2.1.19 like so:
```
(
  claude-code.overrideAttrs rec {
    version = "2.1.19";
    src = prev.fetchzip {
      url = "https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-${version}.tgz";
      hash = "";
    };
    npmDepsHash = "";
  }
)
```
but when I installed, this happened:
```
error: hash mismatch in fixed-output derivation '/nix/store/dk430ln9wac23xdarmh646bka8s7i0ah-source.drv':
         specified: sha256-rfJZaACY+Kbm+0lWOPwAfl/x2yFxskLKZpJJhqlccSY=
            got:    sha256-K2fJf1eRAyqmtAvKBzpAtMohQ4B1icwC9yf5zEf52C8=
error: Cannot build '/nix/store/48r8ixglw8k5595anb6qbdr431z6xi1j-claude-code-2.0.51-npm-deps.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nv9adcd12790h484n6zh30l9ai5nfwiw-claude-code-2.0.51-npm-deps
```
the dependencies are still on version 2.0.51, meaning that I had to update the lockfile as well and that this package can't just be `overrideAttrs`-ed (which is a shame).

So, I opened nvim in my clone of nixpkgs, cd-ed to the package's path and ran the updater, but it doesn't work for me (I'm on NixOS, so I thought it should work the same for everyone):
```
> ./update.sh
path '/home/elpi/Documents/prog/opensource/nixpkgs/pkgs/by-name/cl/claude-code' does not contain a 'flake.nix', searching up
$ nix-instantiate --eval --json --strict /nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/elpi/Documents/prog/opensource/nixpkgs/p
error:
       … while evaluating attribute 'cargo_deps'
         at /nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/eval.nix:118:3:
          117|   go_modules_old = pkg.go-modules.outputHash or null;
          118|   cargo_deps = pkg.cargoDeps.outputHash or null;
             |   ^
          119|   cargo_vendor_deps = pkg.cargoDeps.vendorStaging.outputHash or null;

       … while calling the 'foldl'' builtin
         at /nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/eval.nix:24:5:
           23|     attrPath: root:
           24|     foldl'
             |     ^
           25|       (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: opening file '/home/elpi/Documents/prog/opensource/nixpkgs/pkgs/by-name/cl/claude-code/default.nix': No such file or directory
Traceback (most recent call last):
  File "/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/__init__.py", line 467, in main
    package = update(options)
  File "/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py", line 193, in update
    package = eval_attr(opts)
  File "/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/eval.py", line 144, in eval_attr
    res = run(cmd)
  File "/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/utils.py", line 54, in run
    return subprocess.run(
           ~~~~~~~~~~~~~~^
        command,
        ^^^^^^^^
    ...<5 lines>...
        env=env,
        ^^^^^^^^
    )
    ^
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix-instantiate', '--eval', '--json', '--strict', '/nix/store/a9ifvd6zfkcdj16mg6nkqljqh337cc4p-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/eval.nix', '--argstr', 'importPath', '/home/elpi/Documents/prog/opensource/nixpkgs/pkgs/by-name/cl/claude-code', '--argstr', 'attribute', '["claude-code"]', '--arg', 'isFlake', 'false', '--arg', 'sanitizePositions', 'true']' returned non-zero exit status 1.
```
