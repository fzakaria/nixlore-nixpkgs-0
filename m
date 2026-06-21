From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 14:53:06 +0000
Message-ID: <533592.rc3448602477@nixpkgs.nixlore.dev>
In-Reply-To: <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev> <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#discussion_r3448602477
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -1,100 +1,152 @@
> [...]
> +
> +    runHook postInstall
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -add_rpath "${
> +      lib.makeLibraryPath [ moltenvk ]
> +    }" $out/Applications/Gopher64.app/Contents/MacOS/gopher64

I do not know if the flags can come after the binary, but if yes, this method is a bit better to look at.
```suggestion
    install_name_tool $out/Applications/Gopher64.app/Contents/MacOS/gopher64 \
      -add_rpath "${lib.makeLibraryPath [ moltenvk ]}"
```
