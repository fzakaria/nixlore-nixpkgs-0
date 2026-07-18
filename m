From: "shofel" <shofel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-openstackclient: "openstack server create" fails with ClientManager.is_service_available() positional-args mismatch (osc-lib skew)
Date: Sat, 18 Jul 2026 20:17:05 +0000
Message-ID: <543175.c5012771709@nixpkgs.nixlore.dev>
In-Reply-To: <543175@nixpkgs.nixlore.dev>
References: <543175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543175#issuecomment-5012771709
X-GitHub-Login: shofel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Root cause: stale `src` hash, already fixed on master by `d4d028a336f6`.**

This isn't an "osc-lib too old" bug. On the channel I hit it on (`26.11.20260616.567a49d`), the `osc-lib` derivation was `version = "4.6.0"` but its `src` hash was still the **4.5.0** hash:

- `9d8d19737f50` (`python3Packages.osc-lib: 4.5.0 -> 4.6.0`, 2026-05-19) set `tag = version` to `4.6.0` but left `hash = "sha256-HYRm3GdgGUZqi7sqe2wmni2t0t7Ox3qJAukGABKPoyY="`.
- That hash is the **4.5.0** source: `nix-prefetch-github openstack osc-lib --rev 4.5.0` → `sha256-HYRm3Gdg…`, whereas `--rev 4.6.0` → `sha256-XwOJSd3k…`.
- With a matching cached fixed-output derivation, Nix served the 4.5.0 tree under the `4.6.0` label, so the built `osc_lib.clientmanager.ClientManager.is_service_available` was the narrow 1-arg form — hence the `TypeError`.

Confirmed by building `osc-lib` pinned at `567a49d`:

```
is_service_available(self, service_type: str) -> bool | None   # 1 positional arg -> TypeError
```

This was corrected by **`d4d028a336f6`** (`python314Packages.osc-lib: fix hash which was forgotten to be updated`, 2026-06-22), which restored the real 4.6.0 hash (`sha256-XwOJSd3k…`). On current master, `osc-lib` 4.6.0 has the wide `(service_type, region_name=None, interface='public')` signature — I built the current `python-openstackclient` closure and introspected `ClientManager.is_service_available`, and the 3-arg call binds.

So this is fixed on any nixpkgs newer than `d4d028a336f6` (2026-06-22); older channels just need to update. I'll re-test `openstack server create` against my cloud and close this if it's good.
