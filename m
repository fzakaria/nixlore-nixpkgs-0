From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 15:41:13 +0000
Message-ID: <568938.rc4697321626@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4697321626
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/liberaforms.nix b/nixos/tests/liberaforms.nix
> @@ -0,0 +1,94 @@
> [...]
> +  interactive.nodes.machine =
> +    { config, ... }:
> +    {
> +      virtualisation.forwardPorts = [
> +        {
> +          from = "host";
> +          host.port = config.services.liberaforms.port;
> +          guest.port = config.services.liberaforms.port;

```suggestion
          guest.port = 80;
```

Because we are using reverseProxy in test.
