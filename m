From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 19:15:01 +0000
Message-ID: <569770.c6254021722@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6254021722
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch on the desktop issue! Tracked down what was causing it:

Upstream CLI releases set `OPENCODE_CHANNEL = "latest"`, which registers the background service to `service.json` on port 49374 (`0xc0de`). Because we had set `OPENCODE_CHANNEL = "prod"`, the CLI was writing to `service-prod.json` on a hashed port instead. Meanwhile, `@opencode/client` in Desktop polls `service.json`, so it never saw the service come up and timed out.

Pushed an update addressing everything:
- **Desktop service connection**: Changed `OPENCODE_CHANNEL` to `"latest"` (and patched `service-config.ts` so `prod` is also handled as canonical `service.json`), so Desktop connects immediately and loads the UI.
- **Darwin launcher**: Applied @delafthi's fix to use `makeWrapper` instead of a symlink for macOS `opencode-desktop` to resolve the helper app crash.
- **Linux resources**: Patched `process.resourcesPath` in `early.ts` and `sidecar-probe.ts` so icons and version probes resolve to `$out/opt/opencode-desktop/resources`.
- **Optional Wayland**: Added a `waylandSupport ? stdenv.hostPlatform.isLinux` argument to `opencode` per @graham33's question, so it stays enabled by default on Linux but can be disabled via override.
