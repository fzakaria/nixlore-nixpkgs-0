From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 19:59:32 +0000
Message-ID: <436160.rc2296787703@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296786410@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296786410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296787703
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${python3Packages.python}/bin/python3 $out/bin/nmgui \
> +      --add-flags "$out/opt/nmgui/app/main.py" \
> +      "''${gappsWrapperArgs[@]}"
> +  '';

actually hold on, this might not work considering there isn't a bin to start with... so your approach is fair enough actually. But you need to be careful to not accidentally double-wrap.
