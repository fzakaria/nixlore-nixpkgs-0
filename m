From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] force-riscv: init at 0.9.0-unstable-2023-10-17
Date: Sun, 03 Aug 2025 19:01:16 +0000
Message-ID: <429179.rc2250095793@nixpkgs.nixlore.dev>
In-Reply-To: <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
References: <429179@nixpkgs.nixlore.dev> <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429179#discussion_r2250095793
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/force-riscv/package.nix b/pkgs/by-name/fo/force-riscv/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      done
> +
> +      rm -r utils/handcar/make_area
> +
> +      cp -r 3rd_party/py/ $out/3rd_party/
> +      cp -r config/ utils/ $out/
> +      cp -r riscv/arch_data/ $out/riscv/
> +    '';

```suggestion
    ''
      runHook preInstall
      mkdir -p $out/{fpix,riscv,3rd_party}

      # SimApiHANDCAR.so is in bin/ for some reason
      cp -r bin/ py/ $out/
      cp -r fpix/bin/ $out/fpix/

      for binary in $out/{bin/friscv,fpix/bin/fpix_riscv}; do
        wrapProgram $binary \
          --prefix PYTHONPATH : ${pythonPath}
      done

      rm -r utils/handcar/make_area

      cp -r 3rd_party/py/ $out/3rd_party/
      cp -r config/ utils/ $out/
      cp -r riscv/arch_data/ $out/riscv/
      
      runHook postInstall
    '';
```
