From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: add libnotify dependency
Date: Mon, 12 Oct 2026 22:17:32 +0000
Message-ID: <569595.rc4252811292@nixpkgs.nixlore.dev>
In-Reply-To: <569595.rc4239478131@nixpkgs.nixlore.dev>
References: <569595@nixpkgs.nixlore.dev> <569595.rc4239478131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569595#discussion_r4252811292
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
> @@ -75,8 +78,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    xvfb-run
>    ];
>  
> +  checkPhase = ''
> +    runHook preCheck
> +    xvfb-run -s '-screen 0 1280x720x24' pytest
> +    runHook postCheck
> +  '';

then i think that would be better solution. This approach masks all the affordances provided by pytestCheckHook
