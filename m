From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactrix: init at 0.3.0
Date: Thu, 20 Aug 2026 21:49:38 +0000
Message-ID: <504268.rc3825627050@nixpkgs.nixlore.dev>
In-Reply-To: <504268.rc3824675784@nixpkgs.nixlore.dev>
References: <504268@nixpkgs.nixlore.dev> <504268.rc3824675784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504268#discussion_r3825627050
X-GitHub-Login: deadbaed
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

Just retried, both open for me.

Since my inspiration for this package was NetNewsWire, I am curious if that wrapper works for you: it's in nixpkgs as [net-news-wire](https://search.nixos.org/packages?query=net-news-wire#show=net-news-wire).
