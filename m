From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovim-require-check-hook: make sure plugin scripts are sourced
Date: Tue, 02 Jun 2026 20:40:38 +0000
Message-ID: <527228.rc3344283805@nixpkgs.nixlore.dev>
In-Reply-To: <527228.patch.6ff81cfcc572@nixpkgs.nixlore.dev>
References: <527228@nixpkgs.nixlore.dev> <527228.patch.6ff81cfcc572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527228#discussion_r3344283805
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -664,6 +665,14 @@ assertNoAdditions {
>      checkInputs = [ self.nvim-cmp ];
>    };
>  
> +  cmp-buffer = super.cmp-buffer.overrideAttrs {
> +    checkInputs = [ self.nvim-cmp ];

Actually, these should be using `dependencies` since it's a real dependency not an optional one.
