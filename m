From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 04:01:23 +0000
Message-ID: <510425.rc3176061546@nixpkgs.nixlore.dev>
In-Reply-To: <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176061546
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +      (lib.makeBinPath runtimePrograms)
> +    ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/pandora_launcher $makeWrapperArgs
> +  '';
> +
> +  inherit (pandora-launcher') meta;

This will accidentally inherit `meta.pos`, meaning NixOS Search will link to the unwrapped package file.

Something like `removeAttrs meta ["pos"]` or `{ inherit (meta) description etc; }` should work better.
