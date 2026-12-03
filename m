From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Thu, 03 Dec 2026 23:22:16 +0000
Message-ID: <594593.rc4792987197@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4792987197
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      ''}
> +      ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
> +        --prefix PATH : "${lib.makeBinPath runtimePrograms}"
> +      ''}
> +    )
> +
> +    wrapProgram $out/bin/SJMCL ''${makeWrapperArgs[@]}

Let's double-quote `"''${makeWrapperArgs[@]}"` to prevent word splitting and globbing.

```suggestion
    makeWrapperArgs+=(
      --prefix PATH : ${lib.makeBinPath jdks}
      ${lib.optionalString (lib.isString curseForgeAPIKey) ''
        --set-default SJMCL_CURSEFORGE_API_KEY ${lib.escapeShellArg curseForgeAPIKey}
      ''}
      ${lib.optionalString stdenv.hostPlatform.isLinux ''
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
        --prefix PATH : "${lib.makeBinPath runtimePrograms}"
      ''}
    )

    wrapProgram $out/bin/SJMCL "''${makeWrapperArgs[@]}"
```
