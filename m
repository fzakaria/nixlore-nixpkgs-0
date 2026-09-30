From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 13:33:17 +0000
Message-ID: <568572.rc4145150996@nixpkgs.nixlore.dev>
In-Reply-To: <568572.rc4143867357@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.rc4143867357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4145150996
X-GitHub-Login: kilianar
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

I don’t think the standard phases work here. We need a custom `buildPhase` to build the C shared library, and the default `checkPhase` relies on `getGoDirs` from the default build phase, so it ends up skipping the tests.
