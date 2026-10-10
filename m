From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: add libnotify dependency
Date: Sat, 10 Oct 2026 22:48:18 +0000
Message-ID: <569595.rc4239478131@nixpkgs.nixlore.dev>
In-Reply-To: <569595.patch.e40ccc53c53e@nixpkgs.nixlore.dev>
References: <569595@nixpkgs.nixlore.dev> <569595.patch.e40ccc53c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569595#discussion_r4239478131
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

does `pytest-xvfb` work?
