From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Thu, 08 Oct 2026 20:11:27 +0000
Message-ID: <567116.rc4223653595@nixpkgs.nixlore.dev>
In-Reply-To: <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev> <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#discussion_r4223653595
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/crowdanki/default.nix b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-j6yucnZF/Q04+KFGX3+FGs9DojAx0Xc50055f/eprqU=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/crowd_anki";
> +
> +  postInstall = ''
> +    ln -s ${pythonEnv}/${python3.sitePackages} "$out/$installPrefix/dist"

You can instead use `preInstall` and simplify to `ln -s ${pythonEnv}/${pythonEnv.sitePackages} dist`.
