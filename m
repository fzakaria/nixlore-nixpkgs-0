From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Mon, 16 Nov 2026 08:39:04 +0000
Message-ID: <568938.rc4583542162@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4583542162
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 8000;
> +      description = "Liberaforms service port.";
> +    };
> +
> +    openPorts = lib.mkOption {

I see few services using openPorts option, but many more are using openFirewall instead which is more intuitive as well.

```suggestion
    openFirewall = lib.mkOption {
```
