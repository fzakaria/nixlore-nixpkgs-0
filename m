From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Sat, 02 Aug 2025 05:12:01 +0000
Message-ID: <430136.rc2249125916@nixpkgs.nixlore.dev>
In-Reply-To: <430136.rc2248257519@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.rc2248257519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2249125916
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conman.nix b/nixos/modules/services/misc/conman.nix
> @@ -0,0 +1,101 @@
> [...]
> +          };
> +    in
> +    mkIf cfg.enable {
> +      assertions = [
> +        {
> +          assertion = (cfg.configFile == null) != (cfg.config == null);
> +          message = "Either but not both `configFile` and `config` must be specified for conman.";
> +        }

Nah, this one's good. I'm proposing adding one more
