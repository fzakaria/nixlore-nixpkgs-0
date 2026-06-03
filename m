From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Wed, 03 Jun 2026 20:53:15 +0000
Message-ID: <522032.rc3351853389@nixpkgs.nixlore.dev>
In-Reply-To: <522032.patch.3df801383da4@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.patch.3df801383da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3351853389
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
> +      --chdir "$out/lib/bambuddy" \
> +      --prefix PYTHONPATH : "$out/lib/bambuddy" \
> +      --prefix PATH : ${ffmpeg}/bin \
> +      --add-flags "backend.app.main:app"

Dont know if it is a me issue, but i had to add this line to be able to reach the application from another host:

```suggestion
    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
      --chdir "$out/lib/bambuddy" \
      --prefix PYTHONPATH : "$out/lib/bambuddy" \
      --prefix PATH : ${ffmpeg}/bin \
      --add-flags "backend.app.main:app"
      --add-flags "--host 0.0.0.0"
```
