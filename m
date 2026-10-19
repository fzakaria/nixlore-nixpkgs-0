From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: disable updater
Date: Mon, 19 Oct 2026 12:15:10 +0000
Message-ID: <574774.c6266964542@nixpkgs.nixlore.dev>
In-Reply-To: <574774@nixpkgs.nixlore.dev>
References: <574774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574774#issuecomment-6266964542
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@STRUCTiX  Currently this PR disables update checks by patching `UpdateChecker.tsx` (replacing `settings?.update_checks_enabled ?? false` with `false`). I'd suggest using the upstream environment variable instead.

The env var mechanism comes from cjpais/Handy#1576 (my PR): `HANDY_DISABLE_UPDATER=1` disables the updater at runtime without persisting anything to the user's settings, and it also covers the backend/update-trigger paths rather than only the React component. The Handy repo's flake uses it in the wrapper. This is much less fragile than substituting a TSX file, which can break on frontend refactors and does not affect things like `trigger_update_check` or tray/menu update paths.

So once a Handy version containing cjpais/Handy#1576 is available, please drop the `UpdateChecker.tsx` patch and use `HANDY_DISABLE_UPDATER` in the wrapper instead, e.g.:

```nix
gappsWrapperArgs = [
  "--set HANDY_DISABLE_UPDATER 1"
];
```

(or the equivalent `makeWrapper` args)
