From: "EntropyRoot" <EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/memos: fix port selection when opening the firewall
Date: Wed, 25 Nov 2026 05:19:17 +0000
Message-ID: <592826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592826
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125051917.rkSJPxBiO7Fr6zLCEbOnbExLIBo5XdAITWRTuQ5-z_Q@z>

## Description of changes

Fixes #561969

`services.memos` configures its listening port via `settings.MEMOS_PORT` rather than a top-level `port` option, so enabling `services.memos.openFirewall` failed NixOS evaluation with `attribute 'port' missing`.

This change:
- Derives `networking.firewall.allowedTCPPorts` from `cfg.settings.MEMOS_PORT` (handling both string and integer values, and falling back to Memos's default `8081` if `MEMOS_PORT` is unset).
- Documents on `services.memos.environmentFile` that `settings.MEMOS_PORT` should match if the port is overridden via a runtime environment file, since Nix cannot inspect runtime files during evaluation.

Also handle empty `MEMOS_PORT` (`""`) by falling back to `8081` (matching Memos v0.31.0 / viper behavior) instead of failing in `lib.toInt ""`.

## Testing

Evaluated the resulting `networking.firewall.allowedTCPPorts` on Linux across six cases (default `"5230"`, custom string/integer port, unset `MEMOS_PORT` falling back to `8081`, `openFirewall = false`, and custom `environmentFile`), and verified formatting with `nixfmt --check`:

```console
$ nix-instantiate --eval --strict -E '(import ./nixos { configuration = { services.memos = { enable = true; openFirewall = true; }; }; }).config.networking.firewall.allowedTCPPorts'
[ 5230 ]
```

## Things done

- [x] `nix-instantiate --eval --strict` (x86_64-linux)
- [x] `nixfmt --check nixos/modules/services/misc/memos.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592826
base-commit: 1023ab5a71031f5be93e3a516a22d062d5ebd993
