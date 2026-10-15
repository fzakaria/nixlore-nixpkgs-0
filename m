From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] scummvm: 2026.3.0 -> 2026.4.0, modernize, init games
Date: Thu, 15 Oct 2026 17:55:13 +0000
Message-ID: <573278.rc4286451287@nixpkgs.nixlore.dev>
In-Reply-To: <573278.patch.e932059e2664@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev> <573278.patch.e932059e2664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278#discussion_r4286451287
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
> @@ -63,37 +37,57 @@ let
> [...]
>          installPhase = ''
>            runHook preInstall
>  
> -          mkdir -p $out/bin $out/share/{applications,${pname},doc/${pname}}
> +          mkdir -p $out/share/{${pname},doc/${pname}}
>  
>            ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/doc/${pname}") docs)}
>            ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/${pname}") files)}

A possible simplification.

```suggestion
         ${lib.concatMapStringsSep "\n" (f: "mv ${f} $out/share/doc/${pname}") docs}
         ${lib.concatMapStringsSep "\n" (f: "mv ${f} $out/share/${pname}") files}
```
