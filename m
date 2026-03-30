From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Mon, 30 Mar 2026 10:26:02 +0000
Message-ID: <504078.rc3008908400@nixpkgs.nixlore.dev>
In-Reply-To: <504078.rc3006842704@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev> <504078.rc3006842704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#discussion_r3008908400
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix

I think the `sg-nvim` failure might be a flake.
I just ran `nix build "github:GaetanLepage/nixpkgs/update/neovim-unwrapped#vimPlugins.sg-nvim" --rebuild --repair` and it succeeded.

Edit: It's flaky, but it appears to fail most of the time.

My suggestion (don't mind if this is done in a follow-up PR):

- [ ] Exclude `sg.health` from the `sg-nvim` require checks.
- [ ] Exclude all `conjure-spec.*` modules from the `conjure` require checks
      (They aren't needed at runtime).
