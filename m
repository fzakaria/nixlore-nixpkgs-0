From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 22:12:54 +0000
Message-ID: <543971.rc3651148764@nixpkgs.nixlore.dev>
In-Reply-To: <543971.rc3650979607@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.rc3650979607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3651148764
X-GitHub-Login: cybardev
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

I use a built-in macOS utility `system_profiler` in the script. I thought I had to do this so the system bin dirs are made available to the script so that util can be called. If that is not the case and the script can call anything in system bin dirs, I can remove it.
