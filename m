From: "YuriNek0" <YuriNek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] evil-winrm, evil-winrm-py: fix runtime dependency failures
Date: Sat, 19 Sep 2026 06:35:34 +0000
Message-ID: <564799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564799
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix two runtime failures in the WinRM clients.

### evil-winrm

Starting the application fails with:

```
cannot load such file -- csv (LoadError)
```

Ruby 3.4 no longer includes csv as a default gem, while `winrm-fs` requires it. Add csv to the bundle and add a startup/version test.

### evil-winrm-py

Opening a connection fails with:

```
TypeError: _TransportHTTPEWP.send() got an unexpected keyword argument 'retries_on_read_timeout'
```

Upstream explicitly pins pypsrp to 0.8.1: https://github.com/adityatelange/evil-winrm-py/blob/v1.7.0/setup.py

The package previously relaxed all dependency constraints, allowing
the incompatible pypsrp 0.9.1 transport API.

Add an explicit legacy version option to the pypsrp expression and
select it for evil-winrm-py. Restrict dependency relaxation to
prompt_toolkit and tqdm. The default pypsrp 0.9.1 derivation is unchanged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

## AI assistance disclosure

OpenCode using OpenAI gpt-6-astra assisted with the implementation, commit messages, and this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564799
base-commit: 0d09407335a5640fb18cb9608f674797694b45cd
