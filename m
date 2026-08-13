From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 9.6.0 -> 9.20.0
Date: Thu, 13 Aug 2026 14:54:22 +0000
Message-ID: <552240.c5282056294@nixpkgs.nixlore.dev>
In-Reply-To: <552240@nixpkgs.nixlore.dev>
References: <552240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552240#issuecomment-5282056294
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump is functionally blocked on Bun: the resulting binary can't open a WebSocket, so `duo run` fails on every invocation.

9.10.0 requires a Bun >= 1.4 runtime. On Bun < 1.4, `http(s).request` emits a `response` event with status 101 rather than the `upgrade` event, so the bundled `ws` client takes its `req.on('response')` branch and emits `unexpected-response`. The Duo CLI reports that as a handshake failure and gives up after 5 retries:
```
[WebSocketWorkflowClient] WebSocket upgrade rejected with HTTP 101 Switching Protocols
WebsocketStreamError: WebSocket upgrade failed with HTTP status 101
Workflow could not connect to the Workflow service.
```
Upstream pins this explicitly in `mise/config.toml` ("Bun >= 1.4 is required: the WebSocket transport relies on the `http(s).request` 'upgrade' event", referencing oven-sh/bun#5951) and installs the rolling `canary` release in CI, so the binaries they publish to npm are unaffected.

Our derivation builds with `bun build --compile --target=bun`, which embeds the *build-time* Bun as the standalone runtime. With `bun-1.3.13` from nixpkgs that produces a `Bun/1.3.13` binary (`strings` on the output confirms it), which is below the floor.

Verified with `ws` against `wss://echo.websocket.org/`, with and without a custom `https.Agent`:

- bun 1.3.10 -> `unexpected-response 101 Switching Protocols`
- bun 1.4.0 (GitHub `canary`) -> connection opens
- node 22 -> connection opens

There's no clean fix available yet. Bun 1.4.0 has no stable release (latest is `bun-v1.3.14`, and `bun@canary` on npm is still `1.3.14-canary.*`); 1.4.0 only exists behind the rolling GitHub `canary` tag, whose asset is remutated on each build and so has no stable hash to pin. Bumping our `bun` to 1.3.14 would not help either.

Options as I see them: hold this until Bun 1.4.0 tags stable and `bun` is bumped in nixpkgs, or override `bun` for `gitlab-duo` alone with a canary fetch (at the cost of a hash that breaks unpredictably). Merging as-is ships a `duo` whose main command cannot run.
