From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: avoid functions in tests array
Date: Sun, 07 Jun 2026 17:57:27 +0000
Message-ID: <528782.c4643471266@nixpkgs.nixlore.dev>
In-Reply-To: <528782@nixpkgs.nixlore.dev>
References: <528782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528782#issuecomment-4643471266
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to test my understanding because I'm not this familiar with the inner workings of nixpkgs helpers like `callPackage`: the magic of `callPackage` adds two extra attributes to the `test` attribute set, right? And that `nix-update` iterates over all `test` attributes, expecting them to be derivations.

Exactly.
To illustrate, I reran `nix-update -u --build --test deno` on master and the output was:
```
$ nix-instantiate --eval --json --strict /nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/ubuntu/nixpkgs --argstr attribute '["deno"]' --arg isFlake false --arg sanitizePositions true
$ nix-shell --extra-experimental-features 'flakes nix-command' /home/ubuntu/nixpkgs/maintainers/scripts/update.nix --argstr package deno --argstr skip-prompt true

Going to be running update for following packages:
 - deno-2.8.0


Running update for:
Enqueuing group of 1 packages
 - deno-2.8.0: UPDATING ...
 - deno-2.8.0: DONE.

Packages updated!
$ nix-instantiate --eval --json --strict /nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/ubuntu/nixpkgs --argstr attribute '["deno"]' --arg isFlake false --arg sanitizePositions true
Package maintainers:
  - Jack (@06kellyjac)
  - Olivér Falvai (@ofalvai)
  - Mynacol (@Mynacol)
$ nom build --extra-experimental-features 'nix-command flakes' -L --extra-experimental-features 'flakes nix-command' -f /home/ubuntu/nixpkgs deno
Finished at 17:54:52 after 1s
$ git -C /home/ubuntu/nixpkgs diff -- /home/ubuntu/nixpkgs/pkgs/by-name/de/deno
$ nom build --extra-experimental-features 'nix-command flakes' -L --extra-experimental-features 'flakes nix-command' -f /home/ubuntu/nixpkgs deno.tests.basic deno.tests.build-with-unit-tests deno.tests.fail-read-file deno.tests.import-json deno.tests.import-ts deno.tests.librusty_v8-tests deno.tests.override deno.tests.overrideDerivation deno.tests.read-file
error: expression was expected to be a derivation or collection of derivations, but instead was a function
┏━ 1 Errors:
┃ error: expression was expected to be a derivation or collection of derivations, but instead was a function
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 17:55:01 after 8s
Traceback (most recent call last):
  File "/nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/__init__.py", line 489, in main
    run_post_update_checks(options, package)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/__init__.py", line 430, in run_post_update_checks
    nix_test(options, package)
    ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/__init__.py", line 396, in nix_test
    run(cmd, stdout=None)
    ~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/glmzcd99i39jpbs6a7jhm20ip5c5nrf8-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/utils.py", line 54, in run
    return subprocess.run(
           ~~~~~~~~~~~~~~^
        command,
        ^^^^^^^^
    ...<5 lines>...
        env=env,
        ^^^^^^^^
    )
    ^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nom', 'build', '--extra-experimental-features', 'nix-command flakes', '-L', '--extra-experimental-features', 'flakes nix-command', '-f', '/home/ubuntu/nixpkgs', 'deno.tests.basic', 'deno.tests.build-with-unit-tests', 'deno.tests.fail-read-file', 'deno.tests.import-json', 'deno.tests.import-ts', 'deno.tests.librusty_v8-tests', 'deno.tests.override', 'deno.tests.overrideDerivation', 'deno.tests.read-file']' returned non-zero exit status 1.
```
