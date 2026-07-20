From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 06:42:07 +0000
Message-ID: <543446.c5019475773@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5019475773
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yethal I restructured it to take a vendor autoload approach. However, [looking at the shell startup scenarios in the docs](https://www.nushell.sh/book/configuration.html#scenarios), vendor autoloads load after the user config.

Also, only interactive shells load vendor autoloads. IMO this is fine for plugins, since that only needs to run one time anyways (it's idempotent). But for e.g. shell aliases those won't be loaded.
