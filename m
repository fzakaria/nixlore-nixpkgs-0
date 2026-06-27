From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oven-media-engine: 0.17.1-> 0.20.5
Date: Sat, 27 Jun 2026 00:21:13 +0000
Message-ID: <534977.rc3484711506@nixpkgs.nixlore.dev>
In-Reply-To: <534977.patch.63ab58e13ea9@nixpkgs.nixlore.dev>
References: <534977@nixpkgs.nixlore.dev> <534977.patch.63ab58e13ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534977#discussion_r3484711506
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oven-media-engine/package.nix b/pkgs/by-name/ov/oven-media-engine/package.nix
> @@ -2,37 +2,40 @@
> [...]
>    pcre2,
>    hiredis,
> +  spdlog,
> +  whisper-cpp,
>  }:
>  
> +let
> +  ffmpeg-ome = callPackage ./ffmpeg-minimal.nix { };

You should pass this in as a package argument so it's easy to replace it (e.g. with one that has libfdk_aac enabled).

Even just

```
ffmpeg-ome ? callPackage ./ffmpeg-minimal.nix {},
```

should help.
