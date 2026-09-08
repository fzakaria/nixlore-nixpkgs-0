From: "amethystium" <amethystium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3.13Packages.torch with CUDA (sm_120 / Blackwell, RTX 50xx) not covered by cache.nixos-cuda.org
Date: Tue, 08 Sep 2026 18:53:07 +0000
Message-ID: <555389.c5590216867@nixpkgs.nixlore.dev>
In-Reply-To: <555389@nixpkgs.nixlore.dev>
References: <555389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555389#issuecomment-5590216867
X-GitHub-Login: amethystium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer! I tried adding Flox's cache as a substituter and testing with a dry-run:

`nix-build '<nixpkgs>' -A python3Packages.torch \
  --arg config '{ cudaSupport = true; cudaCapabilities = [ "12.0" ]; }' \
  --dry-run \
  --substituters "https://cache.flox.dev https://cache.nixos.org" \
  --trusted-public-keys "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="`

python3.13-torch-2.11.0.drv is still listed under "will be built" rather than fetched. I suspect this is a revision mismatch — Flox's docs mention their cache is built from selected nixos-unstable revisions, and one of the fetchable paths in my dry-run output was python3-3.13.15-env, while my system is on python3.13.14. So it looks like Flox's cache could work for this combination on their own pinned nixpkgs revision, but doesn't produce a hit against the exact derivation hash on stock nixos-26.05.

Pinning to github:flox/nixpkgs/* as recommended would presumably resolve this, but that's a bigger change than I was looking to make just to avoid a one-off local build. Leaving this open in case it's still useful data point for sm_120/Python 3.13 coverage on the official cache.nixos-cuda.org side.
