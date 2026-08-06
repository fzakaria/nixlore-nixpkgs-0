From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nono: 0.68.0 -> 0.71.0
Date: Thu, 06 Aug 2026 02:14:12 +0000
Message-ID: <549724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549724
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nolabs-ai/nono/blob/refs/tags/v0.71.0/CHANGELOG.md

Some new tests exercise [command_policies](https://nono.sh/docs/cli/features/dangerous-command-blocking) which fail within the sandbox and also on NixOS. A simple verification against 0.68 shows that this failure is not new with the upgrade, so I'd suggest we proceed.

Here's a simple repro.
```
𑁱 profile=/tmp/nono-elf-repro.json
cat > "$profile" <<'EOF'
{
  "meta": {
    "name": "elf-repro",
    "description": "Minimal tool-sandbox profile to exercise the ELF closure walk"
  },
  "workdir": { "access": "none" },
  "command_policies": {
    "commands": {
      "sh": {
        "executable": "/bin/sh",
        "sandbox": {
          "environment": { "allow_vars": ["PATH", "HOME"] }
        }
      }
    }
  }
}
EOF

𑁱 profile=/tmp/nono-elf-repro.json nix run nixpkgs#nono run -- --profile "$profile" --verbose -- sh -c 'echo reached-the-child'

  nono v0.68.0
2026-08-06T02:04:15.142833Z  INFO Loading profile from path: /tmp/nono-elf-repro.json
2026-08-06T02:04:15.143394Z  INFO Loading profile from path: /tmp/nono-elf-repro.json
  Capabilities:
  ────────────────────────────────────────────────────
<SNIP>
  ────────────────────────────────────────────────────

   scope  Landlock V6 detected
          signal: requested, enforced
          abstract-unix-socket: requested, enforced
2026-08-06T02:04:15.147455Z  INFO Landlock available (Landlock V6, features: Basic filesystem access control, File rename across directories (Refer), File truncation (Truncate), TCP network filtering, Device ioctl filtering, Signal and abstract UNIX socket scoping)
nono: Sandbox initialization failed: failed to resolve ELF dependency 'libc.so.6' for /nix/store/kw26hfd5b653cn2lm6yfh0q7y18d6d9l-gcc-15.3.0-libgcc/lib/libgcc_s.so.1
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549724
base-commit: 5fb08bdc778428c1e7d2726aa18ad3531b246694
