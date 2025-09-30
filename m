From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Tue, 30 Sep 2025 22:59:52 +0000
Message-ID: <446904.rc2393014636@nixpkgs.nixlore.dev>
In-Reply-To: <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2393014636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Ds ./rastertotmtr $out/lib/cups/filter/rastertotmtr
> +    install -d $out/share/cups/model/EPSON
> +    install ../ppd/*.ppd $out/share/cups/model/EPSON

```suggestion
    install ../ppd/*.ppd -D -t $out/share/cups/model/EPSON
```
