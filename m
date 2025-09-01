From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: init at 0.1.1
Date: Mon, 01 Sep 2025 13:06:39 +0000
Message-ID: <439121.rc2313915641@nixpkgs.nixlore.dev>
In-Reply-To: <439121.patch.1b0478e165bf@nixpkgs.nixlore.dev>
References: <439121@nixpkgs.nixlore.dev> <439121.patch.1b0478e165bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439121#discussion_r2313915641
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -0,0 +1,128 @@
> [...]
> +        services.angrr.enableNixGcIntegration = lib.mkDefault config.nix.gc.automatic;
> +      }
> +
> +      {
> +        systemd.services.angrr = {
> +          description = "Auto Nix GC Roots Retention";
> +          script = ''
> +            ${cfg.package}/bin/angrr run \

```suggestion
            ${lib.getExe cfg.package} run \
```
