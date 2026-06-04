From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Thu, 04 Jun 2026 07:43:42 +0000
Message-ID: <522032.rc3354325069@nixpkgs.nixlore.dev>
In-Reply-To: <522032.rc3351853389@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.rc3351853389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3354325069
X-GitHub-Login: onatustun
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

```
./result/bin/bambuddy --help
Usage: uvicorn [OPTIONS] APP

Options:
  --host TEXT                     Bind socket to this host.  [default:
                                  127.0.0.1]
  --port INTEGER                  Bind socket to this port. If 0, an available
                                  port will be picked.  [default: 8000]
```

Bambuddy has built in defaults for host and port. These are configurable so if you wanted to use 0.0.0.0 instead you can do that. You would configure these in a service module but if you are manually running the package you can pass the flags manually like "bambuddy --host 0.0.0.0". To configure bambuddy you would not edit the package but pass your configurations via flags, enviornment variables or files etc.
