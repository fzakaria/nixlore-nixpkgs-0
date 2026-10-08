From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Thu, 08 Oct 2026 16:47:20 +0000
Message-ID: <567116.rc4221741712@nixpkgs.nixlore.dev>
In-Reply-To: <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev> <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#discussion_r4221741712
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/crowdanki/default.nix b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/crowd_anki";
> +
> +  postInstall = ''
> +    ln -s ${pythonEnv}/${python3.sitePackages} "$out/$installPrefix/dist"
> +  '';
> +
> +  patches = [ ./0001-Default-snapshot_path-to-XDG_DATA_HOME-crowdanki.patch ];

This patch shouldn't be necessary. Instead, you can make a `meta.longDescription` that shows an example of how to configure `snapshot_path` using `withConfig`. See https://github.com/NixOS/nixpkgs/blob/8c2e162be3a3be26217c08e55017a647d5ffbf5d/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix#L38 for an example of this in another add-on.
