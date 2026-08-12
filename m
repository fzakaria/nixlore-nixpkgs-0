From: "nv2k" <nv2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Wed, 12 Aug 2026 05:07:20 +0000
Message-ID: <551713.c5262545778@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5262545778
X-GitHub-Login: nv2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the `x86_64-linux` package live on NixOS with Cinnamon/X11. The app launches, authenticates, and regular ChatGPT conversations work, but I found two separate issues.

### 1. Upstream crash when opening Git-backed Codex threads

Codex/ChatGPT Desktop `26.803.81509` reproducibly exits when opening existing local Codex threads associated with a Git repository.

Two controlled thread-opening reproductions generated `SIGILL` coredumps with the same signature:

- the crashing native thread was named `git`;
- the last relevant log line was `[git-repo-watcher] Starting git repo watcher`;
- the faulting instruction was `ud1`, consistent with an intentional Chromium/Node trap;
- there was no OOM event.

Regular ChatGPT conversations remained usable.

The crash still reproduced when launching through the package's internal launcher and bypassing the outer Nix wrapper arguments described below. Therefore, the wrapper bug is not required to trigger the Git-worker crash.

I reported the Linux-specific reproduction upstream:

https://github.com/openai/codex/issues/38123

### 2. The Wayland condition in `--add-flags` is passed literally

On an X11 session where neither Wayland flag should be added, the generated binary wrapper still passed these literal arguments:

```text
${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto
--enable-features=WaylandWindowDecorations
--enable-wayland-ime=true}}
```

The escaped parameter expansion supplied to `makeWrapper --add-flags` is embedded as command-line arguments. It is not evaluated later by a shell.

Launching through `chatgpt-launcher` directly removed those bogus arguments.

The condition should instead be evaluated inside the shell launcher, for example by constructing a runtime argument array before the final `exec`:

```bash
waylandFlags=()

if [[ -n "${NIXOS_OZONE_WL:-}" && -n "${WAYLAND_DISPLAY:-}" ]]; then
  waylandFlags=(
    --ozone-platform-hint=auto
    --enable-features=WaylandWindowDecorations
    --enable-wayland-ime=true
  )
fi

exec "$CHATGPT_EXECUTABLE" "${waylandFlags[@]}" "$@"
```

The wrapper problem is directly fixable in this PR. The Git-worker crash appears to be an independent upstream application bug.
