From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 21 Sep 2025 11:07:01 +0000
Message-ID: <440972.rc2366178704@nixpkgs.nixlore.dev>
In-Reply-To: <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2366178704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  installPhase = ''
> +    icoFileToHiColorTheme tibia.ico tibia $out
> +
> +    mkdir -p $out/bin
> +    cp -r * $out/bin
> +    mv $out/bin/Tibia $out/bin/${pname}
> +
> +    echo "${fhsEnv}/bin/${fhsEnv.name} -c \"$out/bin/${pname}\"" > $out/bin/Tibia

```suggestion
```
Put buildFHSEnv below and start it using runScript in buildFHSEnv.
