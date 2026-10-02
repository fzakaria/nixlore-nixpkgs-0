From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Fri, 02 Oct 2026 12:04:06 +0000
Message-ID: <569225.c5951923808@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225#issuecomment-5951923808
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream stopped doing versioned releases a while ago so i don't think theres anything to pull from i dont think theres an internal version bump either

This works with new commits and doesn't require tagged releases: `passthru.updateScript = unstableGitUpdater { };` and this should as well:

``` nix
passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```

Examples:
- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ni/nixpkgs-hammering/package.nix
