From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nakama: disable telemetry by default
Date: Fri, 10 Oct 2025 23:32:20 +0000
Message-ID: <450822.rc2422265551@nixpkgs.nixlore.dev>
In-Reply-To: <450822.rc2422213182@nixpkgs.nixlore.dev>
References: <450822@nixpkgs.nixlore.dev> <450822.rc2422213182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450822#discussion_r2422265551
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
> @@ -19,6 +20,12 @@ buildGoModule rec {
>  
>    subPackages = [ "." ];
>  
> +  postPatch = lib.optionalString (!enableTelemetry) ''
> +    substituteInPlace main.go \
> +      --replace-fail  "os.Getenv(\"NAKAMA_TELEMETRY\") != \"0\"" \
> +                      "false"

Done
