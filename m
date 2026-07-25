From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sat, 25 Jul 2026 12:04:33 +0000
Message-ID: <535595.rc3650136576@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3650136576
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +    keyFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = "Path to GitLab container registry certificate-key.";
> +    };
> +    defaultForProjects = lib.mkOption {
> +      type = lib.types.bool;
> +      default = cfg.registry.enable;
> +      defaultText = lib.literalExpression "config.\${config.services.gitlab.registry.enable}";

I think this is supposed to be the reference to the configuration option from a global perspective:

```suggestion
      defaultText = lib.literalExpression "config.services.gitlab.registry.enable";
```

See for example [1](https://github.com/NixOS/nixpkgs/blob/3c293e782c514503f6c6b623c0ec80c9b1a605f8/nixos/modules/tasks/lvm.nix#L52), 2
