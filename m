From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:53:38 +0000
Message-ID: <451163.rc2423198424@nixpkgs.nixlore.dev>
In-Reply-To: <451163.r3327670668@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev> <451163.r3327670668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163#discussion_r2423198424
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/specify-cli/package.nix b/pkgs/by-name/specify-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    platformdirs
> +    readchar
> +    truststore
> +  ];
> +
> +  pythonImportsCheck = [ "specify_cli" ];
> +
> +  meta = with lib; {

Lets avoid using `with lib;` around the `meta` block. While it has been used a lot in the past, it is discouraged today, because it increase eval time at large scale, and as known caveats.
