From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Mon, 25 May 2026 14:32:49 +0000
Message-ID: <522032.rc3298696477@nixpkgs.nixlore.dev>
In-Reply-To: <522032.patch.3df801383da4@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.patch.3df801383da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3298696477
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
> +      --chdir "$out/lib/bambuddy" \
> +      --prefix PYTHONPATH : "$out/lib/bambuddy" \
> +      --prefix PATH : ${ffmpeg}/bin \
> +      --add-flags "backend.app.main:app"

When running the application, you get an error about writing to read-only filesystem (nix store)
Adding defaults for out of nix store directories

```suggestion
    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
      --chdir "$out/lib/bambuddy" \
      --prefix PYTHONPATH : "$out/lib/bambuddy" \
      --prefix PATH : ${ffmpeg}/bin \
      --set-default DATA_DIR  /var/lib/bambuddy \
      --set-default LOG_DIR /var/lib/bambuddy/logs \
      --add-flags "backend.app.main:app"
```
