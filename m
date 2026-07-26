From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sun, 26 Jul 2026 19:41:51 +0000
Message-ID: <535595.rc3653272588@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3650130823@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3650130823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3653272588
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +        anymore since GitLab 16.0.0.
> +      '';
> +    };
> +    host = lib.mkOption {
> +      type = lib.types.str;
> +      default = config.services.gitlab.host;
> +      defaultText = lib.literalExpression "config.services.gitlab.host";
> +      description = "Address of the GitLab, Gitlab Contianer Registry connects to.";

it's not. That's the whole point of making this a seperate module. GitLab container registry is a fork from CNCF Distribution (fka docker distribution), but has diverged. Currently primarily by introducing a SQL database as metadata storage (the motivation behind this whole thing)
