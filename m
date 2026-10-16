From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Fri, 16 Oct 2026 11:52:36 +0000
Message-ID: <552387.rc4294360745@nixpkgs.nixlore.dev>
In-Reply-To: <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r4294360745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,9 +44,31 @@ let
> [...]
> +    ln -s ${finalAttrs.frontend} $out/lib/bambuddy/static
> +
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe' finalAttrs.passthru.python "uvicorn"} $out/bin/bambuddy \
> +      --chdir "$out/lib/bambuddy" \
> +      --prefix PYTHONPATH : "$out/lib/bambuddy" \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \

```suggestion
      --suffix PATH : ${lib.makeBinPath [ ffmpeg-headless ]} \
```
