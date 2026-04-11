From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:09:43 +0000
Message-ID: <504934.rc3068660106@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068660106
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      --output="$out/images"
> +    ${x2t.components.allthemesgen}/bin/allthemesgen \
> +      --converter-dir="$out/bin"\
> +      --src="working"\
> +      --output="$out/images"\
> +      --postfix="ios"\
> +      --params="280,224"
> +    ${x2t.components.allthemesgen}/bin/allthemesgen \

```suggestion
    ${lib.getExe x2t.components.allthemesgen} \
      --converter-dir="$out/bin"\
      --src="working"\
      --output="$out/images"
    ${lib.getExe x2t.components.allthemesgen} \
      --converter-dir="$out/bin"\
      --src="working"\
      --output="$out/images"\
      --postfix="ios"\
      --params="280,224"
    ${lib.getExe x2t.components.allthemesgen} \
```
