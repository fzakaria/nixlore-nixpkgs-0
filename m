From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.8.0 -> 2.8.2
Date: Fri, 05 Jun 2026 22:46:35 +0000
Message-ID: <528526.c4636169899@nixpkgs.nixlore.dev>
In-Reply-To: <528526@nixpkgs.nixlore.dev>
References: <528526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528526#issuecomment-4636169899
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do `nix-update deno -u --build --test --review` on master, the tests fail with a (known to me) error:
```
$ nom build --extra-experimental-features 'nix-command flakes' -L --extra-experimental-features 'flakes nix-command' -f /home/ubuntu/nixpkgs deno.tests.basic deno.tests.build-with-unit-tests deno.tests.fail
-read-file deno.tests.import-json deno.tests.import-ts deno.tests.librusty_v8-tests deno.tests.override deno.tests.overrideDerivation deno.tests.read-file
error: expression was expected to be a derivation or collection of derivations, but instead was a function
┏━ 1 Errors:
┃ error: expression was expected to be a derivation or collection of derivations, but instead was a function
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 22:29:56 after 8s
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
subprocess.CalledProcessError: Command '['nom', 'build', '--extra-experimental-features', 'nix-command flakes', '-L', '--extra-experimental-features', 'flakes nix-command', '-f', '/home/ubuntu/nixpkgs', 'de
no.tests.basic', 'deno.tests.build-with-unit-tests', 'deno.tests.fail-read-file', 'deno.tests.import-json', 'deno.tests.import-ts', 'deno.tests.librusty_v8-tests', 'deno.tests.override', 'deno.tests.overrideDeriv
ation', 'deno.tests.read-file']' returned non-zero exit status 1.
```
I guess we should remove the `deno.tests.override` and `deno.tests.overrideDerivation` attributes. Can we modify `inherit librusty_v8;` to fix that?

Edit: I created https://github.com/NixOS/nixpkgs/pull/528782 to fix that.
