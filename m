From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Sat, 09 Aug 2025 15:26:15 +0000
Message-ID: <427318.rc2264820958@nixpkgs.nixlore.dev>
In-Reply-To: <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev> <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#discussion_r2264820958
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lspx/package.nix b/pkgs/by-name/ls/lspx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir --parent $out/lib
> +    cp --recursive * $out/lib
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${lib.getExe' deno "deno"} $out/bin/${finalAttrs.meta.mainProgram} \

Don't use mainProgram like this. It's unnecessary
