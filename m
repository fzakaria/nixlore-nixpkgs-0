From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 20:59:06 +0000
Message-ID: <516228.c4374439864@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374439864
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I'm not sure either.

I used to use the CachyOS Nyx Flake, and I was able to reproduce the issue on my personal machines using `nixbuild.net` (not reproducible without that remote builder), and not on my work machines building from source. So I patched the ZFS package with the patch in this PR.

Then the Nyx Flake was discontinued, so I switched to [nix-cachyos-kernel](https://github.com/xddxdd/nix-cachyos-kernel), and it was reintroduced. I have since been overriding that Flake's `nixpkgs` input to use my own Nixpkgs branch with this patch.

I think something's in the sandbox that's causing that code path to be reached, but I can't work out what. Either way, it shouldn't be leaking. Maybe its the DetNix I'm using, but it was happening way before I transitioned to DetNix as well - and I was using upstream Nix. As for the remote builder issue, I don't know what they use, but I'd like to think upstream Nix,
