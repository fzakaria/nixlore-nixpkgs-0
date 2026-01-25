From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Sun, 25 Jan 2026 17:15:19 +0000
Message-ID: <482534.r3704096587@nixpkgs.nixlore.dev>
In-Reply-To: <482534@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#pullrequestreview-3704096587
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, came across it by coincidence. Pinging @fsnkty as well, as we're listed as maintainers. 

First off, I think moving to copy/install instead of symlinking is the right way to go.

Some sidenotes:

Before the initial merge I did some digging and found out that qbit deletes the config before writing, as can be seen in the [source code](https://github.com/qbittorrent/qBittorrent/blob/b5825ee01f1cd861e76f8c9bc4d5e4505f2d4cc5/src/base/settingsstorage.cpp#L168). So when trying to write to the config file it will remove the symlink and than write a new config. That explained why the symlink disappeared and qbit can write to the config. I'm not certain if this behavior is still the same, but I expect it is.

Currently changes made in the webUI also do not persist across reboots, [as tested](https://github.com/NixOS/nixpkgs/blob/46f9cf8e9ca5506787793b41a2025119fe0d354b/nixos/tests/qbittorrent.nix#L171).

So this is what happens at the moment
- symlink gets made
- optionally: user makes changes
- qbit deletes symlink and writes config
A restart or changes to the declarative config repeat this cycle. So changes do not persist when using a declarative config.
