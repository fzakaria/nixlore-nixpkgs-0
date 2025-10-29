From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.14
Date: Wed, 29 Oct 2025 05:39:42 +0000
Message-ID: <456669.rc2471792586@nixpkgs.nixlore.dev>
In-Reply-To: <456669.patch.4802269fc04f@nixpkgs.nixlore.dev>
References: <456669@nixpkgs.nixlore.dev> <456669.patch.4802269fc04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456669#discussion_r2471792586
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ldflags = [
> +    "-X github.com/0xzer0x/go-pray/internal/version.version=${finalAttrs.version}"
> +    "-X github.com/0xzer0x/go-pray/internal/version.buildTime=1980-01-01T00:00:00Z"
> +  ];
> +
> +  # NOTE: Create temporary config file to supress missing config error
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    printf 'calculation: { method: "UAQ" }\nlocation: { lat: 0, long: 0 }\n' > tmpconfig.yml

(unrelated to Nix code) weird for the program to ask for a location config when generating completions 🤔
