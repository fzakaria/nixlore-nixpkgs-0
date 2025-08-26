From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Tue, 26 Aug 2025 17:17:08 +0000
Message-ID: <436160.rc2301639712@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2301639712
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/nmgui \
> +      --add-flags "$out/opt/nmgui/app/main.py" \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      "''${gappsWrapperArgs[@]}"

This will be the first time adding `gappsWrapperArgs` to `PYTHONPATH`.

Not wrong, just I haven't seen it before in nixpkgs.
