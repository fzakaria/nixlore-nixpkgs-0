From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] gomodel: init at 0.2.3, add nixos module
Date: Sat, 10 Oct 2026 10:47:06 +0000
Message-ID: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds GoModel, an OpenAI- and Anthropic-compatible AI gateway written in Go, positioned as a faster, leaner alternative to LiteLLM and Portkey, plus a NixOS service module.

Features (from upstream README):
- Request caching, cost tracking, budgets, rate limits
- Virtual models, automatic failover, provider rotation
- MCP gateway, plugin system, workflow engine
- Svelte 5 web dashboard (built and embedded via //go:embed)

Build notes:
- Uses buildGo127Module + npmHooks.npmConfigHook + fetchNpmDeps for the embedded Svelte dashboard at web/dashboard/.
- prePatch lowers go.mod's go directive from 1.27.3 to 1.27.2; 1.27.3 is a patch release with no new language or stdlib features, so this only widens the accepted toolchain. Remove the prePatch when nixpkgs bumps Go past 1.27.3.
- doCheck = false: the test suite requires live Redis/Postgres/Mongo.

NixOS module:
- `services.gomodel` runs the gateway under systemd with `DynamicUser`, `StateDirectory` (private under /var/lib/private), and standard hardening (`ProtectSystem=strict`, `PrivateTmp`, `PrivateDevices`, `PrivateUsers`, `RestrictAddressFamilies`, `RestrictNamespaces`, `RestrictRealtime`, `RestrictSUIDSGID`, `SystemCallFilter`, `UMask=0077`).
- Configuration is exposed as a typed NixOS option backed by `pkgs.formats.yaml` with `freeformType`, so any upstream key is accepted while still letting us ship typed defaults (port, etc.).
- Optional `openFirewall` opens `services.gomodel.port` on `networking.firewall.allowedTCPPorts`. Secrets can be passed via `environmentFiles`.

Maintainer addition: I'm a first-time maintainer; the `ser` entry is included in this commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572448
base-commit: c21daeb2d3e1d218b5ec450190dc31a4d42517d9
