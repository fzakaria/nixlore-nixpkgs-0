From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 12:34:38 +0000
Message-ID: <570837.c6016358353@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#issuecomment-6016358353
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Did some minor redacting with `$redacted`; full logs are below.
```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."banana".config.system.build.nixos-rebuild', '--no-link'], kwargs={'stdout': -1}, env=None, append_local_env=None
fetching git input 'git+file:///home/sophie/$redacted'
warning: Git tree '/home/sophie/$redacted' is dirty
debug: nixos_rebuild.process: captured output with stdout='/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf\n', stderr=None
debug: nixos_rebuild.services: detected newer version of script, re-exec'ing, current=/nix/store/6d6s62p0ikd5q9r0x48l35llpjv321hh-nixos-rebuild-ng-26.11/bin/nixos-rebuild, new=/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/bin/nixos-rebuild
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixos-system'], kwargs={'capture_output': True}, env=None, append_local_env=None
debug: nixos_rebuild.process: captured output with stdout='', stderr="error: file 'nixos-system' was not found in the Nix search path (add it using $NIX_PATH or -I)\n"
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."banana".config.system.build.toplevel', '--no-link'], kwargs={'stdout': -1}, env=None, append_local_env=None
error:
       … while fetching the input 'git+file:///home/sophie/$redacted'

       error: getting working directory status: could not read directory '/home/sophie/$redacted': Value too large for defined data type (libgit2 error code = 2)
Traceback (most recent call last):
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 443, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 406, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<6 lines>...
        grouped_nix_args=grouped_nix_args,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/services.py", line 315, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<5 lines>...
        grouped_nix_args=grouped_nix_args,
    )
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/services.py", line 174, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<3 lines>...
        | grouped_nix_args.flake_eval_flags,
    )
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/nix.py", line 94, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/ivsg2ny84pc5frg8379i8aivddqryr8q-nixos-rebuild-ng-26.11-armv7l-unknown-linux-gnueabihf/lib/python3.14/site-packages/nixos_rebuild/process.py", line 182, in run_wrapper
    r = subprocess.run(
        final_args,
    ...<5 lines>...
        **kwargs,
    )
  File "/nix/store/45gv13bc8ihxa4iaq5qbgvp3djzrq2mf-python3-armv7l-unknown-linux-gnueabihf-3.14.7/lib/python3.14/subprocess.py", line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."banana".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.

```
