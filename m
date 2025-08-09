From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Sat, 09 Aug 2025 20:40:26 +0000
Message-ID: <427318.rc2264960324@nixpkgs.nixlore.dev>
In-Reply-To: <427318.rc2264820958@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev> <427318.rc2264820958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#discussion_r2264960324
X-GitHub-Login: yzhou216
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

It's good use of it here IMO.  There's no file created at `$out/bin` yet, and the only file will be created is `$out/bin/lspx`.  If `mainProgram` in the future ever changes, this is the easiest to maintain.
