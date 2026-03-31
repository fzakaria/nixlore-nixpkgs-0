From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Tue, 31 Mar 2026 06:17:21 +0000
Message-ID: <504873.rc3013750060@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3012515051@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3012515051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3013750060
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jai-jail.nix b/nixos/modules/programs/jai-jail.nix
> @@ -0,0 +1,43 @@
> [...]
> +      default = pkgs.jai-jail;
> +      defaultText = lib.literalExpression "pkgs.jai-jail";
> +      description = "The jai package to use.";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    security.wrappers.jai-jail = {

Thanks for catching this. I also had to manually specify `/` as the home directory for the `jai` user.
