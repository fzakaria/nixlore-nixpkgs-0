From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 16:58:40 +0000
Message-ID: <450602.rc2433346617@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2433161218@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2433161218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433346617
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymap-drawer/package.nix b/pkgs/by-name/ke/keymap-drawer/package.nix
> @@ -1,4 +1,28 @@
> [...]
> +          fetchSubmodules = true;
> +        };
> +        # keymap-drawer only requires tree-sitter-devicetree grammer, and
> +        # the tests fail with numereous TREE_SITTER_LANGUAGE_VERSION
> +        # related failures related to other grammers. Hence we disable the
> +        # tests altogether, hoping that in the future this python3.override
> +        # won't be needed at all.
> +        doInstallCheck = false;

Here's the tail of the build log:

```
Rewriting #!/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13 to #!/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7
wrapping `/nix/store/yg7qvyfw48i13frp62ybrzz9z2f79sp9-python3.13-keymap-drawer-0.22.1/bin/keymap'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.22.1 in the output of the command /nix/store/yg7qvyfw48i13frp62ybrzz9z2f79sp9-python3.13-keymap-drawer-0.22.1/bin/keymap --version
0.22.1
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: keymap_drawer
```

TBH I'm too surprised that these phases are still being run - I suspect that this is due to the `*installCheck` -> `*[cC]heck*` renaming found both [here](https://github.com/NixOS/nixpkgs/blob/e657b896620d59da27648042cbe13a29e688ef8a/pkgs/development/interpreters/python/mk-python-derivation.nix#L392-L396) and perhaps with `.overrideAttrs`.
