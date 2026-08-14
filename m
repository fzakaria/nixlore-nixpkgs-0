From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockoutcitylauncher: init at 2.4.6
Date: Fri, 14 Aug 2026 14:25:43 +0000
Message-ID: <550811.rc3784557850@nixpkgs.nixlore.dev>
In-Reply-To: <550811.patch.7817c77a65fd@nixpkgs.nixlore.dev>
References: <550811@nixpkgs.nixlore.dev> <550811.patch.7817c77a65fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550811#discussion_r3784557850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    mkdir -p "$out/share/${finalAttrs.pname}"
> +    rm -f "$out/share/${finalAttrs.pname}/resources/default_app.asar"
> +
> +    mkdir -p "$out/share/${finalAttrs.pname}"
> +    cp -r dist/*-unpacked/resources{,.pak} "$out/share/${finalAttrs.pname}"
> +
> +    makeWrapper ${lib.getExe electron} "$out/bin/${finalAttrs.pname}" \
> +      --add-flag $out/share/${finalAttrs.pname}/resources/app.asar \

Please replace pname with the literal strings. Any overwrite that changes pname likely breaks the package and this is an anti pattern which is actively being removed.
