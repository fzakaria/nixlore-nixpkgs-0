From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlpage: add `updateScript`
Date: Thu, 15 Oct 2026 20:44:41 +0000
Message-ID: <574594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574594
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlpage: add updateScript

Assisted-by: Claude-Code

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A sqlpage
/nix/store/j7n5h5m2bz6868qi25vywnv3rjzjjs8p-sqlpage-0.47.0
```
  - [ ] aarch64-linux
  - [x] aarch64-darwin
```bash
> nix-build -A sqlpage
/nix/store/8q27bxfk3qx7az5nxmk9dahbwkqrck03-sqlpage-0.47.0
```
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
[1] 2993440
ts=2026-10-18T20:48:07.836Z level=info msg="Configuration directory does not exist, creating it: ./sqlpage" target=sqlpage::app_config
ts=2026-10-18T20:48:07.836Z level=info msg="No DATABASE_URL provided, /tmp/tmp.pCCDPER1eP/sqlpage/sqlpage.db is writable, creating a new database file." target=sqlpage::app_config
ts=2026-10-18T20:48:07.836Z level=info msg="Configuration loaded from ./sqlpage" target=sqlpage::app_config
ts=2026-10-18T20:48:07.837Z level=info msg="Not applying database migrations because './sqlpage/migrations' does not exist" target=sqlpage::webserver::database::migrations
ts=2026-10-18T20:48:07.865Z level=info target=sqlpage::webserver::http

✨ SQLPage v0.47.0 started successfully! ✨

View your website at:
🔗 http://127.0.0.1:18080

Create your pages with SQL files in:
💻 /tmp/tmp.pCCDPER1eP

Happy coding! 🚀
ts=2026-10-18T20:48:09.843Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/ client.address=127.0.0.1
1
ts=2026-10-18T20:48:09.855Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/apexcharts.b5114c602265edf0.js client.address=127.0.0.1
/apexcharts.b5114c602265edf0.js 200
ts=2026-10-18T20:48:09.860Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/favicon.205238b85f0d6755.svg client.address=127.0.0.1
/favicon.205238b85f0d6755.svg 200
ts=2026-10-18T20:48:09.865Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/sqlpage.16f3970fdcfcfd7f.css client.address=127.0.0.1
/sqlpage.16f3970fdcfcfd7f.css 200
ts=2026-10-18T20:48:09.871Z level=info msg="200 OK" target=sqlpage::access http.request.method=GET url.path=/sqlpage.c4c7295270b79aff.js client.address=127.0.0.1
/sqlpage.c4c7295270b79aff.js 200
ts=2026-10-18T20:48:10.173Z level=info msg="Closing all database connections..." target=sqlpage::webserver::database
ts=2026-10-18T20:48:10.174Z level=info msg="Server stopped gracefully. Goodbye!" target=sqlpage
```
```bash
# does the update script work?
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
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 574594 --no-shell --print-result

================================================================================
PR #574594: sqlpage: 0.45.0 -> 0.47.0
================================================================================
Author: 81reap
Branch: 81reap:sqlpage-typescript-frontend -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
1 package built:
sqlpage

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-574594-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574594`
Commit: `5d647bda89d97dca946978eed85af4f018bf8161`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>sqlpage</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-574594-1/nixpkgs
```
```bash
> nix run nixpkgs#nixpkgs-review -- pr 574594 --no-shell --print-
result

================================================================================
PR #574594: sqlpage: 0.45.0 -> 0.47.0
================================================================================
Author: 81reap
Branch: 81reap:sqlpage-typescript-frontend -> NixOS:master
State: open

[...]

--------- Report for 'aarch64-darwin' ---------
1 package built:
sqlpage

Logs can be found under:
/Users/praybh/.cache/nixpkgs-review/pr-574594/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574594`
Commit: `5d647bda89d97dca946978eed85af4f018bf8161`

---
### `aarch64-darwin`
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>sqlpage</li>
  </ul>
</details>


$ git worktree remove -f /Users/praybh/.cache/nixpkgs-review/pr-574594/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574594
base-commit: 13aacc037030987355eb6cc77daf49c6a0d63118
