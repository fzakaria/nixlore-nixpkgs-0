From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre: disable flaky test_recipe_browser_qt test
Date: Mon, 11 May 2026 12:41:41 +0000
Message-ID: <519020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519020
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test has failed a few times, including on [hydra](https://hydra.nixos.org/build/327812063/nixlog/1) and in a `nixpkgs-review` session. Seems like it occasionally tries to access the internet, based on the thrown python exception:
```
======================================================================
ERROR: test_recipe_browser_qt (calibre.scraper.test_fetch_backend.TestFetchBackend.test_recipe_browser_qt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-9.7.0/src/calibre/scraper/test_fetch_backend.py", line 94, in test_recipe_browser_qt
    self.do_recipe_browser_test(Browser)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/build/calibre-9.7.0/src/calibre/scraper/test_fetch_backend.py", line 157, in do_recipe_browser_test
    r = get('/redirect')
  File "/build/calibre-9.7.0/src/calibre/scraper/test_fetch_backend.py", line 116, in get
    raw = res.read()
  File "/build/calibre-9.7.0/src/calibre/scraper/qt.py", line 57, in read
    self._wait()
    ~~~~~~~~~~^^
  File "/build/calibre-9.7.0/src/calibre/scraper/qt.py", line 52, in _wait
    raise ex
urllib.error.URLError: <urlopen error NetworkError.RemoteHostClosedError: Connection closed>

----------------------------------------------------------------------
```
ZHF: #516381

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519020
base-commit: 714cf941b9cd5e1026e7dc9bfe7b62a074606806
