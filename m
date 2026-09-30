From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 11:05:28 +0000
Message-ID: <568572.rc4143867357@nixpkgs.nixlore.dev>
In-Reply-To: <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4143867357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
> @@ -1,26 +1,34 @@
> [...]
>      runHook postBuild
>    '';
>  
> +  checkPhase = ''
> +    runHook preCheck
> +    go test ./...
> +    runHook postCheck
> +  '';

Can we not use the standard phases of buildGoModule?
