From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 10 Jul 2026 17:40:19 +0000
Message-ID: <535695.rc3560874212@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3560874212
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,51 @@ in
> [...]
> +    assertions = [
> +      {
> +        assertion = config.process.reloadSignal != null && config.process.reloadCommand != null;
> +        message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
> +      }
> +    ];
> +
> +    process.reloadCommand =

`mkIf` + `mkForce`
