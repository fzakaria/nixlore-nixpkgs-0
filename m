From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Sat, 18 Jul 2026 08:56:52 +0000
Message-ID: <501153.rc3608043010@nixpkgs.nixlore.dev>
In-Reply-To: <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r3608043010
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    makeWrapper ${electron}/bin/electron $out/bin/OscGoesBrrr \
> +      --add-flags $out/lib/OscGoesBrrr
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    sed -i "s|Exec=OscGoesBrrr|Exec=$out/bin/OscGoesBrrr|" $out/share/applications/oscgoesbrrr.desktop

This is actually not recommended. See https://github.com/NixOS/nixpkgs/issues/308324
