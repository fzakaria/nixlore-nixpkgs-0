From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli 1.0.9 -> 1.0.12
Date: Sat, 28 Mar 2026 21:33:20 +0000
Message-ID: <504194.c4148853148@nixpkgs.nixlore.dev>
In-Reply-To: <504194@nixpkgs.nixlore.dev>
References: <504194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504194#issuecomment-4148853148
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman I figured it out, it's a Nix regression that has been fixed by now: NixOS/nix#15553. This bug put the home directory of the build user in the sandbox in `"/build"` instead of `/build`.

The build failure was not always reproducible because it depends on specific Nix versions. Both this and #503381 depend on a `HOME` environment variable, but fall back to reading `/etc/passwd` if `HOME` is not set.

I spent some time debugging because I was using the Docker containers to quickly test different Nix versions. Unfortunately, the Nix Docker containers disable the sandbox, which puts the home directory for the build user in `/var/empty` which is not writable. As a consequence, these builds always fail on any version of Nix in Docker.

In my opinion, anything that depends on the home directory in `/etc/passwd` in the build environment should be considered incorrect, because it will not build with `--option sandbox false`. It also couples the build too much to the exact details of the sandbox environment.
