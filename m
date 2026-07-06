From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:54:46 +0000
Message-ID: <534637.rc3531023712@nixpkgs.nixlore.dev>
In-Reply-To: <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev> <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#discussion_r3531023712
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -98,7 +109,7 @@ in
>          truncate -s +${cfg.additionalSpace} "$out/${config.image.fileName}"
>          ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
>        '';
> -      configFile = ./azure-config-user.nix;
> +      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;

```suggestion
      configFile = cfg.configFile;
```

don't have a strong preference if you want to use `inherit (cfg) configFile;` Either.
