From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Sun, 26 Jul 2026 12:30:45 +0000
Message-ID: <543446.c5083474432@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5083474432
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nu should also be added to environment.shells

I'd argue that it should not. Since it's not POSIX compatible, a good number of things will fail to work if it is used as a login shell directly. Officially greenlighting its use as a login shell will result in more support requests.

I believe the idiomatic way to set it up as a "login" shell is by getting a POSIX-compatible login shell to `exec` it after initial environment setup.

This is even more true on NixOS than other distros because we don't have FHS dirs for stuff to fall back on, and persisted environments will go out of date.

I wouldn't be opposed to a comment saying that it's deliberately not added to `environment.shells`, or even a `lib.warn` that explains that nushell is not a suitable login shell on NixOS, pointing users to some docs.
