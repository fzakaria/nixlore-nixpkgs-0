From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactrix: init at 0.3.0
Date: Thu, 20 Aug 2026 21:43:45 +0000
Message-ID: <504268.rc3825591011@nixpkgs.nixlore.dev>
In-Reply-To: <504268.rc3824675784@nixpkgs.nixlore.dev>
References: <504268@nixpkgs.nixlore.dev> <504268.rc3824675784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504268#discussion_r3825591011
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -R Mactrix.app $out/Applications/
> +    mkdir -p $out/bin
> +    makeWrapper "/usr/bin/open" $out/bin/mactrix --add-flags "-a $out/Applications/Mactrix.app --args"

right now (after the force push) building with nixpkgs-review and running `./results/mactrix-aarch64-darwin/bin/mactrix` does nothing, but `open results/mactrix-aarch64-darwin/Applications/Mactrix.app` does open the app. im on macOS 26.5.1
