From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 21:33:36 +0000
Message-ID: <542081.rc4224362010@nixpkgs.nixlore.dev>
In-Reply-To: <542081.rc4223394767@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.rc4223394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4224362010
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Yes, for Python apps, `nix-update-script` is the default. Try `nix eval -f . whisp.updateScript`. Or check the relevant lines in `mk-python-derivation.nix`.
