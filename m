From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Wed, 28 Oct 2026 13:35:31 +0000
Message-ID: <574139.c6470440966@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6470440966
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I did have PROTON_ENABLE_WAYLAND set, it's my bad 👍

No no, that's fine, I was just asking to confirm. It's totally fine to have that variable set, so I've now added xrandr to the env by default.

The package now follows the "conventional" pattern heroic already uses, with `extraPkgs`, `extraLibraries` and `extraEnv` overridable. For the default packages I started from the env heroic had before switching to `umu-run`, but I didn't add all of them: they added about 1 GiB of dependencies on top of the launcher, and some libraries aren't needed anyway, since the launcher runs Proton in WoW64 mode (completed in Wine 11 earlier this year), where Wine only uses 64-bit libraries.

Also, the public download link sometimes redirects to a double-encoded URL (`%252B` instead of `%2B` for the `+` between version and build), which returns 403 and makes `update.sh` fail with "unexpected redirect"; the package itself isn't affected, since `src` uses the versioned URL directly.
I hope it's just a temporary issue on Epic's servers; if it persists, I'll consider handling it in the script.
