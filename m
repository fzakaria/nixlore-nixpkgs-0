From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 09:05:31 +0000
Message-ID: <553735.c5326019588@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5326019588
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkBoolOption` idea is already implemented as `mkToggleOption` (defaults to `default = false` as well) with the bool being the first argument, which I think is better because some people use the `name` to include more description to it, such as:
https://github.com/NixOS/nixpkgs/blob/e5bdc4a41d4c072fe1e3787eaa0320a384741d44/nixos/modules/system/boot/clevis-luks-askpass.nix#L12-L25

However I prefer the `mkBoolOption` name that @Eveeifyeve suggested

Also, if we want to keep exposing the shorthand (boolean defaulting to true option maker), I prefer @numinit's suggestion with `mkEnableOption'` to my original `mkEnabledOption` name, since we are already habituated with `*'` options

And about `example`, it is used by one of the LSP `nixd` or `nil` (one of those two) for auto completions which is handy, even if they could potentially have a special case when `type = lib.types.bool` to auto complete by `!value`
