From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Thu, 28 Aug 2025 17:01:00 +0000
Message-ID: <427615.rc2308010015@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2307991830@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2307991830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2308010015
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm 0644 -t "$out/share/dictd/" ./gcide.{dict.dz,index};
> +
> +    echo "en_US.UTF-8" > "$out/share/dictd/locale";
> +
> +    install -Dm 0644 -t "$out/share/doc/dict-gcide/" ../gcide-${version}/{README,INFO,pronunc.txt};
> +  '';

If I be reading the `diff` correct the main change is adding `runHook preInstall` and `runHook postInstall`, if so then consider it'll be done in the next force-push :-)
