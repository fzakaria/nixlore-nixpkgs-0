From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Thu, 23 Apr 2026 21:06:10 +0000
Message-ID: <510895.rc3133829385@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3133601569@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3133601569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3133829385
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,148 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = lib.pathExists (toString (genAssetsDrv assets) + "/share/v2ray");

I think this assertion would be unnecessary if `assets` and `assetsPath` were merged into a single `assetsPath` option.
