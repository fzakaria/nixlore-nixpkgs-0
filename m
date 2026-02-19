From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Thu, 19 Feb 2026 14:37:01 +0000
Message-ID: <487390.c3927693525@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3927693525
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `generateProviderRc` uses `${placeholder out}`:

https://github.com/NixOS/nixpkgs/blob/09ac1a4dd614f93d8588def74847f810cc9b329c/pkgs/applications/editors/neovim/utils.nix#L267

...which now evaluates to `init.lua`, since `providerLuaRc` is now part of the initrc.
I think besides reverting this PR, the only fix is to put each provider in its own derivation.
