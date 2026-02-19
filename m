From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Thu, 19 Feb 2026 09:34:29 +0000
Message-ID: <471684.rc2826591073@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2825231566@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2825231566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2826591073
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      # Website
> +      colorscheme = lib.mkDefault "catppuccin-mocha";
> +      theme = lib.mkDefault "simple";
> +      animation = lib.mkDefault "simple-frosted-glow";
> +
> +      # Caching
> +      redis_url = lib.mkDefault "redis://127.0.0.1:8082";

You are right, this option wasn't used without the redis-cache feature enabled.
I've commented it out and added a comment about it.

We might want to add redis support in another pull request.
The redis_url setting should be managed by the module, not user.
That's why we shouldn't use lib.mkDefault here, so the user would need to use lib.mkForce to overwrite this option.
