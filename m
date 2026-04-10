From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Fri, 10 Apr 2026 02:55:44 +0000
Message-ID: <486972.rc3061778199@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r3061778199
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    find -type f \( -name "*.d.ts" -o -name "*.map" \) -exec rm -rf {} +
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{lib/tracearr,bin}
> +    cp -r {node_modules,apps,packages,data} $out/lib/tracearr

I think this is too broad. It copies `apps/mobile`, which is licensed under [a proprietary license][1]

> You may NOT redistribute this software in source or compiled form

[1]: https://github.com/connorgallopo/Tracearr/blob/v1.4.20/apps/mobile/LICENSE
