From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: romm: Infinite starting loop
Date: Thu, 29 Oct 2026 05:20:08 +0000
Message-ID: <580387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580387
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When actually launching RomM, the service gets stuck in an infinite restart loop with error `ModuleNotFoundError: No module named 'httpx2'`

### Steps to reproduce

1. Take given flake.nix
2. Run command `nix run .#nixosConfigurations.test.config.system.build.vm`
3. Login as `root` with password `root`
4. Run `journalctl -u romm`
5. Observe failure

### Minimal reproducer
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.test = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # ====
        # Basic system setup
        # ====
        ({ config, lib, ... }: {
          services.romm = {
            enable = true;
            nginx.virtualHost = "test";
          };
          users.users.root.password = "root";
          virtualisation.vmVariant = {
            virtualisation.diskSize = 20480;
            virtualisation.memorySize = 4096;
            virtualisation.writableStoreUseTmpfs = false;
            virtualisation.cores = 3;
          };

        })
      ];
    };
  };
}
```
### Expected behaviour

The service should both:
1. Run successfully
2. Not produce a constant failure loop (`systemd` should know the service has errored, instead of assuming it stopped normally).

### Screenshots

_No response_

### Relevant log output
```console
Oct 28 22:17:32 nas systemd[1]: Starting RomM ROM manager...
Oct 28 22:17:34 nas romm-migrate[113664]: Traceback (most recent call last):
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/1hgwc3y9issdsmsbr4f6q1q8423i1v5x-python3.14-alembic-1.19.1/bin/.alembic-wrapped", line 9, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     sys.exit(main())
Oct 28 22:17:34 nas romm-migrate[113664]:              ~~~~^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/config.py", line 1039, in main
Oct 28 22:17:34 nas romm-migrate[113664]:     CommandLine(prog=prog).main(argv=argv)
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/config.py", line 1029, in main
Oct 28 22:17:34 nas romm-migrate[113664]:     self.run_cmd(cfg, options)
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/config.py", line 963, in run_cmd
Oct 28 22:17:34 nas romm-migrate[113664]:     fn(
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~^
Oct 28 22:17:34 nas romm-migrate[113664]:         config,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:         *[getattr(options, k, None) for k in positional],
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:         **{k: getattr(options, k, None) for k in kwarg},
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:     )
Oct 28 22:17:34 nas romm-migrate[113664]:     ^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/command.py", line 487, in upgrade
Oct 28 22:17:34 nas romm-migrate[113664]:     script.run_env()
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/base.py", line 550, in run_env
Oct 28 22:17:34 nas romm-migrate[113664]:     util.load_python_file(self.dir, "env.py")
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/util/pyfiles.py", line 114, in load_python_file
Oct 28 22:17:34 nas romm-migrate[113664]:     module = load_module_py(module_id, path)
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/util/pyfiles.py", line 132, in load_module_py
Oct 28 22:17:34 nas romm-migrate[113664]:     spec.loader.exec_module(module)  # type: ignore
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "<frozen importlib._bootstrap_external>", line 763, in exec_module
Oct 28 22:17:34 nas romm-migrate[113664]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/alembic/env.py", line 152, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     run_migrations_online()
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/alembic/env.py", line 141, in run_migrations_online
Oct 28 22:17:34 nas romm-migrate[113664]:     context.run_migrations()
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~~^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "<string>", line 8, in run_migrations
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/runtime/environment.py", line 967, in run_migrations
Oct 28 22:17:34 nas romm-migrate[113664]:     self.get_context().run_migrations(**kw)
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/runtime/migration.py", line 609, in run_migrations
Oct 28 22:17:34 nas romm-migrate[113664]:     for step in self._migrations_fn(heads, self):
Oct 28 22:17:34 nas romm-migrate[113664]:                 ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/command.py", line 476, in upgrade
Oct 28 22:17:34 nas romm-migrate[113664]:     return script._upgrade_revs(revision, rev)
Oct 28 22:17:34 nas romm-migrate[113664]:            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/base.py", line 426, in _upgrade_revs
Oct 28 22:17:34 nas romm-migrate[113664]:     for script in reversed(list(revs))
Oct 28 22:17:34 nas romm-migrate[113664]:                            ~~~~^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 807, in iterate_revisions
Oct 28 22:17:34 nas romm-migrate[113664]:     revisions, heads = fn(
Oct 28 22:17:34 nas romm-migrate[113664]:                        ~~^
Oct 28 22:17:34 nas romm-migrate[113664]:         upper,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:     ...<3 lines>...
Oct 28 22:17:34 nas romm-migrate[113664]:         assert_relative_length=assert_relative_length,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:     )
Oct 28 22:17:34 nas romm-migrate[113664]:     ^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 1440, in _collect_upgrade_revisions
Oct 28 22:17:34 nas romm-migrate[113664]:     for rev in self._parse_upgrade_target(
Oct 28 22:17:34 nas romm-migrate[113664]:                ~~~~~~~~~~~~~~~~~~~~~~~~~~^
Oct 28 22:17:34 nas romm-migrate[113664]:         current_revisions=lower,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:         target=upper,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:         assert_relative_length=assert_relative_length,
Oct 28 22:17:34 nas romm-migrate[113664]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:     )
Oct 28 22:17:34 nas romm-migrate[113664]:     ^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 1227, in _parse_upgrade_target
Oct 28 22:17:34 nas romm-migrate[113664]:     return self.get_revisions(target)
Oct 28 22:17:34 nas romm-migrate[113664]:            ~~~~~~~~~~~~~~~~~~^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 537, in get_revisions
Oct 28 22:17:34 nas romm-migrate[113664]:     resolved_id, branch_label = self._resolve_revision_number(id_)
Oct 28 22:17:34 nas romm-migrate[113664]:                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 761, in _resolve_revision_number
Oct 28 22:17:34 nas romm-migrate[113664]:     self._revision_map
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/sqlalchemy/util/langhelpers.py", line 1132, in __get__
Oct 28 22:17:34 nas romm-migrate[113664]:     obj.__dict__[self.__name__] = result = self.fget(obj)
Oct 28 22:17:34 nas romm-migrate[113664]:                                            ~~~~~~~~~^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/revision.py", line 204, in _revision_map
Oct 28 22:17:34 nas romm-migrate[113664]:     for revision in self._generator():
Oct 28 22:17:34 nas romm-migrate[113664]:                     ~~~~~~~~~~~~~~~^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/base.py", line 149, in _load_revisions
Oct 28 22:17:34 nas romm-migrate[113664]:     script = Script._from_path(self, real_path)
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/script/base.py", line 1039, in _from_path
Oct 28 22:17:34 nas romm-migrate[113664]:     module = util.load_python_file(dir_, filename)
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/util/pyfiles.py", line 114, in load_python_file
Oct 28 22:17:34 nas romm-migrate[113664]:     module = load_module_py(module_id, path)
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/542lkz9x4kp4jay8hh5fgm6ff7v970q3-python3-3.14.8-env/lib/python3.14/site-packages/alembic/util/pyfiles.py", line 132, in load_module_py
Oct 28 22:17:34 nas romm-migrate[113664]:     spec.loader.exec_module(module)  # type: ignore
Oct 28 22:17:34 nas romm-migrate[113664]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
Oct 28 22:17:34 nas romm-migrate[113664]:   File "<frozen importlib._bootstrap_external>", line 763, in exec_module
Oct 28 22:17:34 nas romm-migrate[113664]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/alembic/versions/0036_screenscraper_platforms_id.py", line 12, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     from handler.metadata.ss_handler import SCREENSAVER_PLATFORM_LIST
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/handler/metadata/__init__.py", line 5, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     from .csdb_handler import CsdbHandler, csdb_id_from_url
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/handler/metadata/csdb_handler.py", line 23, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     from .base_handler import (
Oct 28 22:17:34 nas romm-migrate[113664]:     ...<4 lines>...
Oct 28 22:17:34 nas romm-migrate[113664]:     )
Oct 28 22:17:34 nas romm-migrate[113664]:   File "/nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1/share/romm/backend/handler/metadata/base_handler.py", line 12, in <module>
Oct 28 22:17:34 nas romm-migrate[113664]:     import httpx2
Oct 28 22:17:34 nas romm-migrate[113664]: ModuleNotFoundError: No module named 'httpx2'
Oct 28 22:17:35 nas systemd[1]: romm.service: Control process exited, code=exited, status=1/FAILURE
Oct 28 22:17:35 nas systemd[1]: romm.service: Failed with result 'exit-code'.
Oct 28 22:17:35 nas systemd[1]: Failed to start RomM ROM manager.
```
### Additional context

I really hope this hasn't done an incomplete migration. If it has, I may need more help than just a fixed package...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.13, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

### Notify maintainers

@DenzoNL @06kellyjac

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580387
