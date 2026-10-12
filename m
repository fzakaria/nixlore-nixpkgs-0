From: "archandanime" <archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kasmweb: safely quote passwords during hash generation
Date: Mon, 12 Oct 2026 04:41:38 +0000
Message-ID: <573070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573070
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `initialize_kasmweb.sh`, passwords are passed directly to `printf` without quotes or a format specifier:

```bash
ADMIN_HASH=$(printf @defaultAdminPassword@${ADMIN_SALT} | sha256sum | cut -c-64)
USER_HASH=$(printf @defaultUserPassword@${USER_SALT} | sha256sum | cut -c-64)
```

This causes issues if a user or admin password has special characters:

- If the password contains `%` (like `%s` or `%d`), `printf` treats it as a format specifier instead of a literal string.
- If the password has spaces or escape characters, bash splits it into separate arguments.

Because of this, the string piped into `sha256sum` gets corrupted, producing the wrong hash. When the user tries to log into the web interface later with the actual password, authentication will fail.

**Changes:** Use `printf '%s' "..."` so the password and salt are always handled as literal strings.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573070
base-commit: 309869d5b1c66e93d700a38d42528a59e8bfacb6
