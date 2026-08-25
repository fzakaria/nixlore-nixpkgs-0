From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Tue, 25 Aug 2026 23:13:13 +0000
Message-ID: <552387.rc3858279993@nixpkgs.nixlore.dev>
In-Reply-To: <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r3858279993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,87 +43,91 @@ let
> [...]
>      mkdir -p $out/bin
>  
> -    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
> +    makeWrapper ${lib.meta.getExe' finalAttrs.passthru.pythonEnv "uvicorn"} $out/bin/bambuddy \
>        --chdir "$out/lib/bambuddy" \
>        --prefix PYTHONPATH : "$out/lib/bambuddy" \
> -      --prefix PATH : ${ffmpeg}/bin \
> +      --prefix PATH : ${lib.strings.makeBinPath [ ffmpeg ]} \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
```
