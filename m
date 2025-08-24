From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 20:48:12 +0000
Message-ID: <436160.rc2296802028@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296786410@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296786410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296802028
X-GitHub-Login: ktechmidas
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

I've checked the outputs carefully, it is just putting nmgui in /nix/store/q6ipjdm08fddb3gyb2kg1lklh4wp8ars-nmgui-1.0.0/bin - I think we've successfully avoided falling into that trap :)
