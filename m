From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authentik: ModuleNotFoundError: No module named 'cachetools'
Date: Sun, 01 Mar 2026 06:52:44 +0000
Message-ID: <495452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495452
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

haii :3

i managed to get this while trying to make authentik start?

### Steps to reproduce

https://github.com/sofiedotcafe/luminarie/blob/d3996b8145f62423795bced4a0c0049b927fd74a/modules/nixos/services/authentik.nix

### Expected behaviour

It should start the server normally, and not result in a start-kill loop

### Screenshots

_No response_

### Relevant log output
```console
Mar 01 08:43:13 authentik ak[1098]: ModuleNotFoundError: No module named 'cachetools'
Mar 01 08:43:13 authentik ak[436]: {"error":"exit status 1","event":"gunicorn process died, restarting","level":"warning","logger":"authentik.router","timestamp":"2026-03-01T08:43:13+02:00"}
Mar 01 08:43:13 authentik ak[436]: {"error":"exit status 1","event":"gunicorn failed to start, restarting","level":"error","logger":"authentik.router","timestamp":"2026-03-01T08:43:13+02:00"}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Loaded config", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347394.0643544, "file": "/nix/store/xg6fi7jqpwblmpn49xiidiqyh2gmcpg6-python3.13-authentik-django-2025.10.1/lib/python3.13/site-packages/authentik/lib/default.yml"}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Loaded environment variables", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347394.064696, "count": 6}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Starting authentik bootstrap", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347394.3077872}
Mar 01 08:43:14 authentik ak[1103]: {"event": "PostgreSQL connection successful", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347394.3129504}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Finished authentik bootstrap", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347394.3130648}
Mar 01 08:43:14 authentik ak[1103]: 2026-03-01 08:43:14 [info     ] waiting to acquire database lock
Mar 01 08:43:14 authentik ak[1103]: 2026-03-01 08:43:14 [info     ] applying django migrations
Mar 01 08:43:14 authentik ak[1103]: {"event": "Booting authentik", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347394.6941435, "version": "2025.10.1"}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347394.6953728, "path": "authentik.enterprise.settings"}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347394.696478, "path": "authentik.enterprise.search.settings"}
Mar 01 08:43:14 authentik ak[1103]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347394.714169, "path": "authentik.stages.authenticator_totp.settings"}
Mar 01 08:43:14 authentik ak[1103]: {"domain_url": null, "event": "Failed to load MMDB database", "exc": "FileNotFoundError(2, 'No such file or directory')", "level": "warning", "logger": "authentik.events.context_processors.mmdb", "path": "/geoip/GeoLite2-ASN.mmdb", "pid": 1103, "schema_name": "public", "timestamp": "2026-03-01T06:43:14.934467"}
Mar 01 08:43:14 authentik ak[1103]: {"domain_url": null, "event": "Failed to load MMDB database", "exc": "FileNotFoundError(2, 'No such file or directory')", "level": "warning", "logger": "authentik.events.context_processors.mmdb", "path": "/geoip/GeoLite2-City.mmdb", "pid": 1103, "schema_name": "public", "timestamp": "2026-03-01T06:43:14.935024"}
qMar 01 08:43:15 authentik ak[1103]: {"domain_url": null, "event": "releasing database lock", "level": "info", "logger": "lifecycle.migrate", "pid": 1103, "schema_name": "public", "timestamp": "2026-03-01T06:43:15.313028"}
Mar 01 08:43:15 authentik ak[1103]: Failed to read config file: /nix/store/xg6fi7jqpwblmpn49xiidiqyh2gmcpg6-python3.13-authentik-django-2025.10.1/lifecycle/gunicorn.conf.py
Mar 01 08:43:15 authentik ak[1103]: Traceback (most recent call last):
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/gunicorn/app/base.py", line 110, in get_config_from_filename
Mar 01 08:43:15 authentik ak[1103]:     spec.loader.exec_module(mod)
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/xg6fi7jqpwblmpn49xiidiqyh2gmcpg6-python3.13-authentik-django-2025.10.1/lifecycle/gunicorn.conf.py", line 143, in <module>
Mar 01 08:43:15 authentik ak[1103]:     run_migrations()
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~~^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/lifecycle/migrate.py", line 115, in run_migrations
Mar 01 08:43:15 authentik ak[1103]:     execute_from_command_line(["", "migrate_schemas"])
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
Mar 01 08:43:15 authentik ak[1103]:     utility.execute()
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~~~^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/django/core/management/__init__.py", line 416, in execute
Mar 01 08:43:15 authentik ak[1103]:     django.setup()
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/django/__init__.py", line 24, in setup
Mar 01 08:43:15 authentik ak[1103]:     apps.populate(settings.INSTALLED_APPS)
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/django/apps/registry.py", line 116, in populate
Mar 01 08:43:15 authentik ak[1103]:     app_config.import_models()
Mar 01 08:43:15 authentik ak[1103]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/django/apps/config.py", line 269, in import_models
Mar 01 08:43:15 authentik ak[1103]:     self.models_module = import_module(models_module_name)
Mar 01 08:43:15 authentik ak[1103]:                          ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
Mar 01 08:43:15 authentik ak[1103]:     return _bootstrap._gcd_import(name[level:], package, level)
Mar 01 08:43:15 authentik ak[1103]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
Mar 01 08:43:15 authentik ak[1103]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/policies/event_matcher/models.py", line 11, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.blueprints.v1.importer import is_model_allowed
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/blueprints/v1/importer.py", line 47, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.enterprise.providers.google_workspace.models import (
Mar 01 08:43:15 authentik ak[1103]:     ...<2 lines>...
Mar 01 08:43:15 authentik ak[1103]:     )
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/enterprise/providers/google_workspace/models.py", line 22, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.lib.sync.outgoing.base import BaseOutgoingSyncClient
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/sync/outgoing/base.py", line 15, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.lib.sync.mapper import PropertyMappingManager
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/sync/mapper.py", line 6, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.core.expression.evaluator import PropertyMappingEvaluator
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/core/expression/evaluator.py", line 13, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from authentik.lib.expression.evaluator import BaseEvaluator
Mar 01 08:43:15 authentik ak[1103]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/expression/evaluator.py", line 11, in <module>
Mar 01 08:43:15 authentik ak[1103]:     from cachetools import TLRUCache, cached
Mar 01 08:43:15 authentik ak[1103]: ModuleNotFoundError: No module named 'cachetools'
Mar 01 08:43:15 authentik ak[436]: {"error":"exit status 1","event":"gunicorn process died, restarting","level":"warning","logger":"authentik.router","timestamp":"2026-03-01T08:43:15+02:00"}
Mar 01 08:43:15 authentik ak[436]: {"error":"exit status 1","event":"gunicorn failed to start, restarting","level":"error","logger":"authentik.router","timestamp":"2026-03-01T08:43:15+02:00"}
Mar 01 08:43:15 authentik ak[1107]: {"event": "Loaded config", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347395.725106, "file": "/nix/store/xg6fi7jqpwblmpn49xiidiqyh2gmcpg6-python3.13-authentik-django-2025.10.1/lib/python3.13/site-packages/authentik/lib/default.yml"}
Mar 01 08:43:15 authentik ak[1107]: {"event": "Loaded environment variables", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347395.7254643, "count": 6}
Mar 01 08:43:15 authentik ak[1107]: {"event": "Starting authentik bootstrap", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347395.9735413}
Mar 01 08:43:15 authentik ak[1107]: {"event": "PostgreSQL connection successful", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347395.978554}
Mar 01 08:43:15 authentik ak[1107]: {"event": "Finished authentik bootstrap", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347395.978663}
Mar 01 08:43:15 authentik ak[1107]: 2026-03-01 08:43:15 [info     ] waiting to acquire database lock
Mar 01 08:43:16 authentik ak[1107]: 2026-03-01 08:43:16 [info     ] applying django migrations
Mar 01 08:43:16 authentik ak[1107]: {"event": "Booting authentik", "level": "info", "logger": "authentik.lib.config", "timestamp": 1772347396.3614018, "version": "2025.10.1"}
Mar 01 08:43:16 authentik ak[1107]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347396.369942, "path": "authentik.stages.authenticator_totp.settings"}
Mar 01 08:43:16 authentik ak[1107]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347396.37328, "path": "authentik.enterprise.settings"}
Mar 01 08:43:16 authentik ak[1107]: {"event": "Loaded app settings", "level": "debug", "logger": "authentik.lib.config", "timestamp": 1772347396.3762934, "path": "authentik.enterprise.search.settings"}
Mar 01 08:43:16 authentik ak[1107]: {"domain_url": null, "event": "Failed to load MMDB database", "exc": "FileNotFoundError(2, 'No such file or directory')", "level": "warning", "logger": "authentik.events.context_processors.mmdb", "path": "/geoip/GeoLite2-ASN.mmdb", "pid": 1107, "schema_name": "public", "timestamp": "2026-03-01T06:43:16.603441"}
Mar 01 08:43:16 authentik ak[1107]: {"domain_url": null, "event": "Failed to load MMDB database", "exc": "FileNotFoundError(2, 'No such file or directory')", "level": "warning", "logger": "authentik.events.context_processors.mmdb", "path": "/geoip/GeoLite2-City.mmdb", "pid": 1107, "schema_name": "public", "timestamp": "2026-03-01T06:43:16.603997"}
`
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260130.62c8382`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0rg35jcbwjcim8di5d97fqvxa3mzjcqp-lix-2.95.0-pre-20260103_d387c9113c73/share`
 - nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`

### Notify maintainers

@jvanbruegge  @rissson

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495452
