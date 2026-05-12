From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Tue, 12 May 2026 11:42:09 +0000
Message-ID: <519345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation
[mlflow/mlflow#17038](https://github.com/mlflow/mlflow/pull/17038) switched the default tracking-server backend from gunicorn to uvicorn. Combined with the GitHub source tree no longer shipping the pre-built JS UI bundle, `mlflow server` is currently unusable in two distinct ways:
```
$ nix-shell -p mlflow-server --run "mlflow server" 
Backend store URI not provided. Using sqlite:///mlflow.db
Registry store URI not provided. Using backend store URI.
2026/05/12 12:49:12 INFO mlflow.store.db.utils: Creating initial MLflow database tables...
2026/05/12 12:49:12 INFO mlflow.store.db.utils: Updating database tables
[MLflow] Security middleware enabled with default settings (localhost-only). To allow connections from other hosts, use --host 0.0.0.0 and configure --allowed-hosts and --cors-allowed-origins.
usage: 3zjgc3ghgbzwad1z3wp4k1fpkai1p7xc-gunicornMlflow [OPTIONS] [APP_MODULE]
3zjgc3ghgbzwad1z3wp4k1fpkai1p7xc-gunicornMlflow: error: argument -m/--umask: invalid auto_int value: 'uvicorn'
```
Independently, `python3Packages.mlflow` builds and serves correctly, but the JS UI bundle is missing so the landing page fails:

Server:
```
$ nix-shell -p python3Packages.mlflow --run "mlflow server"
Backend store URI not provided. Using sqlite:///mlflow.db
Registry store URI not provided. Using backend store URI.
[MLflow] Security middleware enabled with default settings (localhost-only). To allow connections from other hosts, use --host 0.0.0.0 and configure --allowed-hosts and --cors-allowed-origins.
2026/05/12 12:56:55 INFO:     Uvicorn running on http://127.0.0.1:5000 (Press CTRL+C to quit)
2026/05/12 12:56:55 INFO:     Started parent process [204719]
2026/05/12 12:56:57 INFO:     Started server process [204723]
2026/05/12 12:56:57 INFO:     Waiting for application startup.
2026/05/12 12:56:57 INFO:     Application startup complete.
2026/05/12 12:56:57 INFO:     127.0.0.1:51968 - "GET / HTTP/1.1" 200 OK
2026/05/12 12:56:58 INFO:     Started server process [204724]
2026/05/12 12:56:58 INFO:     Waiting for application startup.
2026/05/12 12:56:58 INFO:     Application startup complete.
2026/05/12 12:56:58 INFO:     Started server process [204725]
2026/05/12 12:56:58 INFO:     Waiting for application startup.
2026/05/12 12:56:58 INFO:     Application startup complete.
2026/05/12 12:56:58 INFO:     Started server process [204722]
2026/05/12 12:56:58 INFO:     Waiting for application startup.
2026/05/12 12:56:58 INFO:     Application startup complete.
2026/05/12 12:57:01 INFO mlflow.server.jobs.utils: Registered online_scoring_scheduler periodic task (runs every 1 minute)
```
Client:
```
$ curl -fsS http://127.0.0.1:5000 

Unable to display MLflow UI - landing page (index.html) not found.

You are very likely running the MLflow server using a source installation of the Python MLflow
package.

If you are a developer making MLflow source code changes and intentionally running a source
installation of MLflow, you can view the UI by running the Javascript dev server:
https://github.com/mlflow/mlflow/blob/master/CONTRIBUTING.md#running-the-javascript-dev-server

Otherwise, uninstall MLflow via 'pip uninstall mlflow', reinstall an official MLflow release
from PyPI via 'pip install mlflow', and rerun the MLflow server.
```
## Changes

- `mlflow-server`:  drop the gunicornMlflow shim and its cmd[0] rewrite. The shim aimed at solving a subprocess-imports problem but only for gunicorn. Once mlflow's default switched to uvicorn the substitution intercepted an argv it could not handle. We instead patch it at the library level instead (in python3Packages.mlflow):
- `python3Packages.mlflow`: add `subprocess-pythonpath.patch`. Spawned process now find their modules by populating `PYTHONPATH` before their invocation.
- `python3Packages.mlflow`: build from the PyPI wheel rather than `fetchFromGitHub`, since only the wheel ships the compiled JS UI.

## Tests

### mlflow-server
Server:
```
$ nix-build -A mlflow-server
/nix/store/6kxzw4hy8sgm8h0l47d31ac87zhlmpkc-python3.13-mlflow-3.11.1
$ ./result/bin/mlflow server
Backend store URI not provided. Using sqlite:///mlflow.db
Registry store URI not provided. Using backend store URI.
[MLflow] Security middleware enabled with default settings (localhost-only). To allow connections from other hosts, use --host 0.0.0.0 and configure --allowed-hosts and --cors-allowed-origins.
2026/05/12 13:19:29 INFO:     Uvicorn running on http://127.0.0.1:5000 (Press CTRL+C to quit)
2026/05/12 13:19:29 INFO:     Started parent process [215336]
2026/05/12 13:19:31 INFO:     Started server process [215339]
2026/05/12 13:19:31 INFO:     Waiting for application startup.
2026/05/12 13:19:31 INFO:     Application startup complete.
2026/05/12 13:19:32 INFO:     Started server process [215342]
2026/05/12 13:19:32 INFO:     Waiting for application startup.
2026/05/12 13:19:32 INFO:     Application startup complete.
2026/05/12 13:19:32 INFO:     Started server process [215341]
2026/05/12 13:19:32 INFO:     Waiting for application startup.
2026/05/12 13:19:32 INFO:     Application startup complete.
2026/05/12 13:19:32 INFO:     Started server process [215340]
2026/05/12 13:19:32 INFO:     Waiting for application startup.
2026/05/12 13:19:32 INFO:     Application startup complete.
2026/05/12 13:19:32 INFO mlflow.server.jobs.utils: Registered online_scoring_scheduler periodic task (runs every 1 minute)
2026/05/12 13:19:34 INFO:     127.0.0.1:42060 - "GET / HTTP/1.1" 200 OK
```
Client:
```
$ curl -fsS http://127.0.0.1:5000
<!doctype html><html lang="en"><head><meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1,shrink-to-fit=no"/><link rel="shortcut icon" href="./static-files/favicon.ico"/><meta name="theme-color" content="#000000"/><link rel="manifest" href="./static-files/manifest.json" crossorigin="use-credentials"/><title>MLflow</title><script defer="defer" src="static-files/static/js/main.9479d285.js"></script><link href="static-files/static/css/main.d4520ea4.css" rel="stylesheet"></head><body><noscript>You need to enable JavaScript to run this app.</noscript><div id="root" class="mlflow-ui-container"></div><div id="modal" class="mlflow-ui-container"></div></body></html>
```
### python3Packages.mlflow

Server:
```
$ nix-build -A python3Packages.mlflow
/nix/store/nh15kax0bbsz3jyx45rvxv240z3z07bz-python3.13-mlflow-3.11.1
$./result/bin/mlflow server
Backend store URI not provided. Using sqlite:///mlflow.db
Registry store URI not provided. Using backend store URI.
[MLflow] Security middleware enabled with default settings (localhost-only). To allow connections from other hosts, use --host 0.0.0.0 and configure --allowed-hosts and --cors-allowed-origins.
2026/05/12 13:27:05 INFO:     Uvicorn running on http://127.0.0.1:5000 (Press CTRL+C to quit)
2026/05/12 13:27:05 INFO:     Started parent process [217361]
2026/05/12 13:27:07 INFO:     Started server process [217364]
2026/05/12 13:27:07 INFO:     Waiting for application startup.
2026/05/12 13:27:07 INFO:     Application startup complete.
2026/05/12 13:27:08 INFO:     Started server process [217367]
2026/05/12 13:27:08 INFO:     Waiting for application startup.
2026/05/12 13:27:08 INFO:     Application startup complete.
2026/05/12 13:27:08 INFO:     Started server process [217366]
2026/05/12 13:27:08 INFO:     Waiting for application startup.
2026/05/12 13:27:08 INFO:     Application startup complete.
2026/05/12 13:27:08 INFO:     Started server process [217365]
2026/05/12 13:27:08 INFO:     Waiting for application startup.
2026/05/12 13:27:08 INFO:     Application startup complete.
2026/05/12 13:27:10 INFO mlflow.server.jobs.utils: Registered online_scoring_scheduler periodic task (runs every 1 minute)
2026/05/12 13:27:11 INFO:     127.0.0.1:40446 - "GET / HTTP/1.1" 200 OK
```
Client:
```
$ curl -fsS http://127.0.0.1:5000
<!doctype html><html lang="en"><head><meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1,shrink-to-fit=no"/><link rel="shortcut icon" href="./static-files/favicon.ico"/><meta name="theme-color" content="#000000"/><link rel="manifest" href="./static-files/manifest.json" crossorigin="use-credentials"/><title>MLflow</title><script defer="defer" src="static-files/static/js/main.9479d285.js"></script><link href="static-files/static/css/main.d4520ea4.css" rel="stylesheet"></head><body><noscript>You need to enable JavaScript to run this app.</noscript><div id="root" class="mlflow-ui-container"></div><div id="modal" class="mlflow-ui-container"></div></body></html>
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519345
base-commit: c88807e015bf54046bb787782420f39211a47435
