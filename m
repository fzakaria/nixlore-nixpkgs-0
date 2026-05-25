From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 10:43:16 +0000
Message-ID: <512046.rc3297633740@nixpkgs.nixlore.dev>
In-Reply-To: <512046.rc3297007833@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.rc3297007833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3297633740
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook preInstall
> +    cp -r dist $out
> +    runHook postInstall
> +  '';
> +
> +  meta = funkwhale.meta // {
> +    description = "Frontend for the federated audio platform, Funkwhale";
> +  };

I moved the meta from passthru to the correct scope. `funkwhale.passthru.frontend.meta.position` points to the correct file now.
