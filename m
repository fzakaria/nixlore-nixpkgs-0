From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workerd: init at 1.20261022.1
Date: Sat, 24 Oct 2026 18:31:28 +0000
Message-ID: <578422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Cloudflare's `wrokerd` from npm's prebuilt binaries. On Linux we use `autoPatchelfHook` simmilar to how `wrangler` and `cf` do to avoid building with Bazel ( that's what stalled #355460 )::

https://github.com/NixOS/nixpkgs/blob/578beffb071dfa4187b56e5d6dbeac14bab9294c/pkgs/by-name/cf/cf/package.nix#L58

https://github.com/NixOS/nixpkgs/blob/578beffb071dfa4187b56e5d6dbeac14bab9294c/pkgs/by-name/wr/wrangler/package.nix#L72

Also includes an update script so that future updates can be automated.

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A workerd
/nix/store/xphhm9k3600ffgk7138qpwyhw1hgh4nc-workerd-1.20261022.1
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ tree .
.
├── config.capnp
└── worker.js

1 directory, 2 files

$ cat worker.js 
export default { fetch() { return new Response("Hello from workerd\n"); } };

$ cat config.capnp 
using Workerd = import "/workerd/workerd.capnp";

const config :Workerd.Config = (
  services = [ (name = "main", worker = .hello) ],
  sockets = [ (name = "http", address = "127.0.0.1:18080", http = (), service = "main") ],
);

const hello :Workerd.Worker = (
  modules = [ (name = "worker", esModule = embed "worker.js") ],
  compatibilityDate = "2026-10-22",
);

$ ~/Desktop/nixpkgs/result/bin/workerd serve config.capnp &
[1] 65931

$ curl -s 127.0.0.1:18080
Hello from workerd
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 578422 --no-shell --print-result

================================================================================
PR #578422: workerd: init at 1.20261022.1
================================================================================
Author: 81reap
Branch: 81reap:workerd -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
1 package built:
workerd

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-578422/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578422`
Commit: `ccb63892f13f21e5d47e5e46feba8cd4bf9aa65a`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>workerd</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-578422/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578422
base-commit: 658515812992f5867f211dc132b3ad154d26d5ac
