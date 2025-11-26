From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Wed, 26 Nov 2025 01:58:23 +0000
Message-ID: <463074.c3578494482@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3578494482
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unsure if this is related to issue https://github.com/podman-desktop/podman-desktop/issues/14123, since I could launch the dashboard on Wayland with current 1.22.1 + electron_38.

This is not true for me. If I run it from `c8d4dabc4357a22d1c249a9363998bdb00122544` that was the last version we built from electron_37, then the window is popping up (blurred!) while with current version (built with electron 38) it doesn't.

Which makes me think that perhaps the dashboard missing issue is not specific to this bump - and perhaps better handled separately from this PR. I'd drop the x11 patch and land the version bump for now. WDYT?

---

UPD: nevermind, I think my issue with blurry app was because xwayland wasn't configured to unscale wayland scaling. The blurriness was fixed for me with this change to my home manager config: https://github.com/booxter/nix/commit/167dad28699762a0cfab5bf33e6c3fa3c41abc3f

Since there's a fix for the blurriness, I'm ok with merging the PR as-is.
