From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Sat, 11 Apr 2026 19:08:45 +0000
Message-ID: <488117.c4230016225@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4230016225
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update: Backward-compatible single-instance + multi-instance support

Hi @yuannan, thanks for your patience on this. Based on the review feedback, I've reworked the module so the existing single-instance API works unchanged and multi-instance is opt-in.

### What changed

**Backward compatibility (using the `frp.nix` pattern):**
- The existing `services.llama-cpp = { enable = true; model = ...; }` API continues to work with no changes required
- Internally maps to `instances.""` via `mkRenamedOptionModule` (same pattern as `services.frp`)
- Legacy configs produce `llama-cpp.service` (no trailing dash or suffix)
- `StateDirectory`, `CacheDirectory` all named `llama-cpp` as before
- `modelsPreset` handled via `mkRemovedOptionModule` with migration guidance

**Multi-instance (opt-in):**
- Users who want multiple instances use `services.llama-cpp.instances.<name>` directly
- Each instance creates `llama-cpp-<name>.service` with isolated state/cache dirs
- Port-conflict assertion prevents two instances binding the same `host:port`

**Gentle deprecation notice:**
- Legacy API users see a warning suggesting they consider `instances` — no breakage, just a nudge
- Multi-instance users see no warning

**Readability & DRY refactoring:**
- Verify script: replaced positional `$1`-`$4` params with named `local` variables (`host`, `port`, `enabled`) in all check functions
- ExecStart builder: replaced ~70-line `lib.optionals` chain with `lib.cli.toCommandLine` — a declarative attrset where `null` is omitted, booleans become bare flags, and lists repeat the flag per element
- Added a header comment with brief examples of both single and multi-instance usage

### Manual test results

All tests run via `nix-instantiate --eval --strict`:

| Test | Result |
|---|---|
| Legacy API: `services.llama-cpp.enable` creates `llama-cpp.service` | PASS |
| Legacy API: `StateDirectory=llama-cpp` (no trailing dash) | PASS |
| Legacy API: `extraFlags` passed through to ExecStart | PASS |
| Legacy API: deprecation warning present | PASS |
| Multi-instance: `instances.code` / `instances.chat` create correct services | PASS |
| Multi-instance: separate `StateDirectory` per instance | PASS |
| Multi-instance: no deprecation warning | PASS |
| Multi-instance: typed options (contextSize, embedding, metrics) in ExecStart | PASS |
| Port conflict: two instances on same port triggers assertion | PASS |
| DRY ExecStart: identical flags produced (sorted alphabetically, functionally equivalent) | PASS |
| `llama-cpp-verify` script: contains correct instance data for both paths | PASS |
| Security hardening: `DynamicUser`, `PrivateDevices`, `ProtectSystem=strict` present | PASS |

### Example configs

**Single instance (existing users — no changes needed):**
```nix
services.llama-cpp = {
  enable = true;
  model = "/models/my-model.gguf";
  extraFlags = [ "-c" "4096" "--gpu-layers" "99" ];
};
```
**Multi-instance:**
```nix
services.llama-cpp.instances = {
  code = { enable = true; port = 8090; model = "/models/code.gguf"; contextSize = 4096; };
  chat = { enable = true; port = 8091; model = "/models/chat.gguf"; embedding = true; };
};
```
Happy to address any further feedback.
