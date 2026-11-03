From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sqlpage update script
Date: Tue, 03 Nov 2026 22:20:34 +0000
Message-ID: <582850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582850
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **sqlpage: add updateScript**
- **sqlpage: add _81reap to maintainers**

## on master
```bash
$ nix-shell maintainers/scripts/update.nix --argstr package sqlpage
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/reap/Desktop/nixpkgs/maintainers/scripts/update.nix:308:3:
          307|   '';
          308|   shellHook = ''
             |   ^
          309|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package with an attribute name `sqlpage` does not have a `passthru.updateScript` attribute defined.
```
## on this PR's branch
```bash
$ nix-shell maintainers/scripts/update.nix --argstr package sqlpage

Going to be running update for following packages:
 - sqlpage-0.47.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - sqlpage-0.47.0: UPDATING ...
 - sqlpage-0.47.0: DONE.

Packages updated!
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A sqlpage
/nix/store/fg4wd6id37y4s7s2ffislbbaawrr81rp-sqlpage-0.47.0
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ SQLPAGE=$(readlink -f result)/bin/sqlpage
$SQLPAGE --version
D=$(mktemp -d); cd $D
echo "select 'chart' as component; select 1 as x, 2 as y; select 'button' as component; select 'Docs' as title, 'database' as icon;" > index.sql
LISTEN_ON=127.0.0.1:18080 $SQLPAGE & sleep 2
curl -s http://127.0.0.1:18080/ > page.html
grep -c 'tabler-icon\|<svg' page.html
grep -oE '/(sqlpage|apexcharts|favicon)\.[0-9a-f]{16}\.(js|css|svg)' page.html | sort -u | while read asset; do curl -s -o /dev/null -w "$asset %{http_code}\n" http://127.0.0.1:18080$asset; done

kill %1; cd - >/dev/null; rm -rf $D
sqlpage 0.47.0
[1] 1931878
ts=2026-11-03T22:41:47.468Z level=info msg="Configuration directory does not exist, creating it: ./sqlpage" target=sqlpage::app_config
ts=2026-11-03T22:41:47.468Z level=info msg="No DATABASE_URL provided, /tmp/tmp.1Xw6F0E1vg/sqlpage/sqlpage.db is writable, creating a new database file." target=sqlpage::app_config
ts=2026-11-03T22:41:47.468Z level=info msg="Configuration loaded from ./sqlpage" target=sqlpage::app_config
ts=2026-11-03T22:41:47.468Z level=info msg="Not applying database migrations because './sqlpage/migrations' does not exist" target=sqlpage::webserver::database::migrations
ts=2026-11-03T22:41:47.522Z level=info target=sqlpage::webserver::http

✨ SQLPage v0.47.0 started successfully! ✨

View your website at:
🔗 http://127.0.0.1:18080

Create your pages with SQL files in:
💻 /tmp/tmp.1Xw6F0E1vg

Happy coding! 🚀
ts=2026-11-03T22:41:49.474Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/ client.address=127.0.0.1
1
ts=2026-11-03T22:41:49.486Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/apexcharts.b5114c602265edf0.js client.address=127.0.0.1
/apexcharts.b5114c602265edf0.js 200
ts=2026-11-03T22:41:49.492Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/favicon.205238b85f0d6755.svg client.address=127.0.0.1
/favicon.205238b85f0d6755.svg 200
ts=2026-11-03T22:41:49.498Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/sqlpage.16f3970fdcfcfd7f.css client.address=127.0.0.1
/sqlpage.16f3970fdcfcfd7f.css 200
ts=2026-11-03T22:41:49.503Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/sqlpage.c4c7295270b79aff.js client.address=127.0.0.1
/sqlpage.c4c7295270b79aff.js 200
ts=2026-11-03T22:41:49.805Z level=info msg="Closing all database connections..." target=sqlpage::webserver::database
ts=2026-11-03T22:41:49.806Z level=info msg="Server stopped gracefully. Goodbye!" target=sqlpage
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 582850 --no-shell --print-result -p sqlpage

================================================================================
PR #582850: sqlpage update script
================================================================================
Author: 81reap
Branch: 81reap:sqlpage-update-script -> NixOS:master
State: open

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/582850
--------- Report for 'x86_64-linux' ---------
1 package built:
sqlpage

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-582850-8/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582850 --package sqlpage`
Commit: `6c7aa7b7fd167b47c644d3f5df45a8d9a33b5461`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>sqlpage</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-582850-8/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582850
base-commit: 11db1e8a39ae4960d7cc69bbc3191f91c02198cc
