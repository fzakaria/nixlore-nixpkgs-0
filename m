From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 20:34:53 +0000
Message-ID: <543971.rc3650979607@nixpkgs.nixlore.dev>
In-Reply-To: <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3650979607
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutefetch/package.nix b/pkgs/by-name/cu/cutefetch/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    chmod +x "$out/bin/cutefetch"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/cutefetch" \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
> +        :/usr/bin:/bin:/usr/sbin

I don't have a suggestion, I'm just curious: What terrible Apple eccentricity calls for this?
