From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:24:43 +0000
Message-ID: <517036.r4245667060@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#pullrequestreview-4245667060
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On a first glance:

* I feel the complexity of the unpackPhase can be avoided with `fetchzip`
* it does not use `lib.extendMkDerivation`
* it does not have any documentation or a release notes entry, please make sure to also document how to bootstrap a new package
* it only installs `mainProgram`, many packages will likely require many more files to function, like desktop entries, dbus entries, icons, assets, and manpages.
* having `mainProgram` fall back back to `pname` is a contentious default, for this builder we should make `meta.mainProgram` (or a top-level argument like it) be required.
* the `nixpkgsRoot` approach will not work with flakes.

Zooming out to the bigger picture: 

While `meta.sourceProvenance` is set correctly, we generally want to incentivize building from source in nixpkgs for supply chain security. This builder does push us away from that direction. Aa such, before blazing ahead with this approach I believe some consensus gathering is in order. @nixos/nixpkgs-core.
