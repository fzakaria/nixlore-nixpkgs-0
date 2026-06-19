From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 15:23:20 +0000
Message-ID: <531887.rc3443358481@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3440921822@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3440921822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443358481
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +    npm run test
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    tar -czvf $out/webui.tar.gz dist
> +  '';

These are empty by default but on second look I see these can be overridden. 

https://github.com/NixOS/nixpkgs/blob/465e51a9cc246b8000f3c65c0e0afd462641c0e6/doc/stdenv/stdenv.chapter.md?plain=1#L599

So I will add them. May make additional changes after learning this
