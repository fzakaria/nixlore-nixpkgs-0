From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pdns-recursor: add api.enable to start the built-in webserver
Date: Mon, 24 Aug 2026 23:36:45 +0000
Message-ID: <556253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556253
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Add an `api.enable` option that starts the recursor's built-in webserver (which serves the REST API and Prometheus `/metrics`). Currently `api.address`, `api.port` and `api.allowFrom` are inert: the module renders `webservice.{address,port,allow_from}` but never `webservice.webserver`, so the webserver never starts.

## Behaviour

- `api.enable` defaults to `false`, so **existing configurations are unchanged** (the webserver was already effectively off).
- Setting `services.pdns-recursor.api.enable = true;` starts the built-in webserver on `api.address:api.port`, gated by `api.allowFrom`, serving the REST API (which additionally needs an API key via `settings.webservice.api_key`) and Prometheus metrics at `/metrics`.
- `webserver` is set through the module's existing `mkDefaultAttrs` (i.e. `mkDefault`), so `settings.webservice.webserver` can still override it.

## Testing

Evaluated the module through `nixos/lib/eval-config.nix`:

| `api.enable` | resulting `settings.webservice.webserver` |
|---|---|
| `true` | `true` |
| unset (default) | `false` |

Also verified on a live host that the recursor's webserver then serves `/metrics`. Syntax checked with `nix-instantiate --parse`.

## Things done

- [x] Evaluated the NixOS module change (no package rebuilds; option addition only).
- [ ] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [ ] Tested via one or more NixOS test(s) — existing `nixosTests.pdns-recursor` still applies; no new behaviour to test (default is unchanged).
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`.
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [ ] Added a release notes entry — not needed: additive, backwards-compatible option (default off).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556253
base-commit: 103cb3a0b62b1d0a4560d265cdfbc0af064f6767
