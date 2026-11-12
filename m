From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Thu, 12 Nov 2026 13:14:22 +0000
Message-ID: <577887.rc4550891803@nixpkgs.nixlore.dev>
In-Reply-To: <577887.patch.126525368651@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.patch.126525368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4550891803
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litellm/config-module.nix b/pkgs/by-name/li/litellm/config-module.nix
> @@ -0,0 +1,69 @@
> [...]
> +    default = { };
> +    description = ''
> +      Configuration for LiteLLM.
> +      See <https://docs.litellm.ai/docs/proxy/configs> for more.
> +    '';
> +  };
> +
> +  config.portable.files."config.yaml".source = format.generate "config.yaml" config.settings;

if the `"config.yaml"` here were in option space, then hopefully just like in [wrappers](https://github.com/lassulus/wrappers/blob/main/modules/bat/module.nix#L10) we would not need to repeat it later within a line like this
