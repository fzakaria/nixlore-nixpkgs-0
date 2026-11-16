From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpf-check: init at 3.11.1; redumper-gui: init at 1.2.0
Date: Mon, 16 Nov 2026 03:46:24 +0000
Message-ID: <588848.rc4581777873@nixpkgs.nixlore.dev>
In-Reply-To: <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
References: <588848@nixpkgs.nixlore.dev> <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588848#discussion_r4581777873
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  dotnetFlags = [
> +    "-p:TargetFramework=net10.0"
> +    "-p:TreatWarningsAsErrors=false"
> +  ];
> +
> +  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "--environment"
> +    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"

this is a little unexpected, could you add a comment explaining why it's needed?
