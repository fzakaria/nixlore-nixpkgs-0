From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20240718-145624+f4e9df48 -> 0.2.20250521-115337+25ed6ac4
Date: Wed, 07 Jan 2026 18:54:54 +0000
Message-ID: <459586.rc2669714050@nixpkgs.nixlore.dev>
In-Reply-To: <459586.rc2650959176@nixpkgs.nixlore.dev>
References: <459586@nixpkgs.nixlore.dev> <459586.rc2650959176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459586#discussion_r2669714050
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
> @@ -162,26 +159,29 @@ python311Packages.buildPythonApplication {
> [...]
>    '';
>  
> -  # Expose isl to nix repl as sapling.isl.
> -  passthru.isl = isl;
> +  passthru = {
> +    # Expose isl to nix repl as sapling.isl.
> +    isl = isl;
> +    updateScript = ./update.sh;

I tried it and it doesn't work out of the box, my first guess is it expects the package's source to have a Cargo.lock file, but as you said and as the comment suggests, upstream doesn't commit that. Let's stick with your current update script :)
nix-update log
```console
this derivation will be built:
  /nix/store/b9db7iak2fnbj7nvxr5wp8j6k1a6fdfh-packages.json.drv
building '/nix/store/b9db7iak2fnbj7nvxr5wp8j6k1a6fdfh-packages.json.drv'...

Going to be running update for following packages:
 - sapling-0.2.20240718-145624+f4e9df48


Running update for:
Preparing worktree (new branch 'update-tmp025zl320')
Updating files: 100% (50289/50289), done.
HEAD is now at 877d8f9b57a7 nix-upaddetsd
Enqueuing group of 1 packages
 - sapling-0.2.20240718-145624+f4e9df48: UPDATING ...
 - sapling-0.2.20240718-145624+f4e9df48: ERROR

--- SHOWING ERROR LOG FOR sapling-0.2.20240718-145624+f4e9df48 ----------------------

these 2 derivations will be built:
  /nix/store/k9zl41xzb5lms5q1bh8iggcgbr4zaryh-sapling-isl-0.2.20251203-223938+36205c23.drv
  /nix/store/brw6jncrw3wv7zjgk1nxq9hgqxcdghmh-sapling-0.2.20251203-223938+36205c23.drv
this path will be fetched (224.29 MiB download, 229.15 MiB unpacked):
  /nix/store/c2hyz90m663m5vbr3846xjdqg5lrqk0h-offline
copying path '/nix/store/c2hyz90m663m5vbr3846xjdqg5lrqk0h-offline' from 'https://cache.nixos.org'...
building '/nix/store/k9zl41xzb5lms5q1bh8iggcgbr4zaryh-sapling-isl-0.2.20251203-223938+36205c23.drv'...
error: builder for '/nix/store/k9zl41xzb5lms5q1bh8iggcgbr4zaryh-sapling-isl-0.2.20251203-223938+36205c23.drv' failed with exit code 1;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ab4gmqdv35cla3qr110r1ymf5yq5d1q5-source/addons
       > source root is addons
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/c2hyz90m663m5vbr3846xjdqg5lrqk0h-offline".
       > Done in 0.02s.
       > yarn install v1.22.22
       > [1/4] Resolving packages...
       > warning Resolution field "@stylexjs/babel-plugin@0.4.1" is incompatible with requested version "@stylexjs/babel-plugin@^0.7.0"
       > [2/4] Fetching packages...
       > error Can't make a request in offline mode ("https://registry.yarnpkg.com/_babel_core___core_7.26.0.tgz")
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       For full logs, run 'nix log /nix/store/k9zl41xzb5lms5q1bh8iggcgbr4zaryh-sapling-isl-0.2.20251203-223938+36205c23.drv'.
error: 1 dependencies of derivation '/nix/store/brw6jncrw3wv7zjgk1nxq9hgqxcdghmh-sapling-0.2.20251203-223938+36205c23.drv' failed to build                    
Traceback (most recent call last):
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/__init__.py", line 467, in main                 
    package = update(options)
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py", line 232, in update                 
    update_dependency_hashes(opts, package, update_hash=update_hash)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/dependency_hashes.py", line 177, in update_dependency_hashes
    updater(opts, package.filename, dep_value)                     
    ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/cargo.py", line 153, in update_cargo_lock       
    _update_cargo_lock(opts, filename, cargo_lock)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/cargo.py", line 102, in _update_cargo_lock
    src = _build_cargo_lock(opts, tempdir)
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/cargo.py", line 24, in _build_cargo_lock
    res = run(
        [
    ...<9 lines>...
        ],
    )
  File "/nix/store/vm37fdah1kqvypx4y3yfsx3r33b3zb78-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/utils.py", line 54, in run
    return subprocess.run(
           ~~~~~~~~~~~~~~^
        command,
        ^^^^^^^^
    ...<5 lines>...
        env=env,
        ^^^^^^^^
    )
    ^
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,                                    
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', 'build', '--out-link', '/tmp/nix-shell-1638372-709369690/tmp_5m5ppu_/result', '--impure', '--print-out-paths', '--expr', '\n(import "/tmp/tmp025zl320/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/tmp/tmp025zl320/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."sapling".overrideAttrs (old: {\n  cargoDeps = null;\n  postUnpack = \'\'\n    cp -r "$sourceRoot/${old.cargoRoot or "."}/Cargo.lock" $out\n    exit\n  \'\';\n  outputs = [ "out" ];\n  separateDebugInfo = false;\n})\n', '--extra-experimental-features', 'flakes nix-command
']' returned non-zero exit status 1.


--- SHOWING ERROR LOG FOR sapling-0.2.20240718-145624+f4e9df48 ----------------------
The update script for sapling-0.2.20240718-145624+f4e9df48 failed with exit code 1
Deleted branch update-tmp025zl320 (was 877d8f9b57a7).
```
If you're curious how about how to run or how does `nix-update-script` work, you can read about it in [automatic package updates](https://github.com/NixOS/nixpkgs/blob/3fdc81364fa6b8884644864206ac4b578100d4cf/pkgs/README.md#automatic-package-updates), it mainly calls https://github.com/Mic92/nix-update for the package.
