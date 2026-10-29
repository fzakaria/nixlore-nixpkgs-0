From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Thu, 29 Oct 2026 18:05:03 +0000
Message-ID: <566534.rc4416076952@nixpkgs.nixlore.dev>
In-Reply-To: <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
References: <566534@nixpkgs.nixlore.dev> <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534#discussion_r4416076952
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/configuration.nix b/nixos/tests/rancher/configuration.nix
> @@ -54,6 +54,15 @@ in
> [...]
>        };
> +
> +      specialisation.containerd-v3.configuration = {
> +        services.${rancherDistro}.containerdConfigTemplateV3 = ''
> +          # Base ${rancherDistro} config
> +          {{ template "base" . }}
> +
> +          # MAGIC COMMENT V3

```suggestion
          # MAGIC V3 COMMENT
```

Without this the test checking for the v2 `MAGIC COMMENT` would also pick this one up. Realistically shouldn't be much of an issue, but better to be safe
