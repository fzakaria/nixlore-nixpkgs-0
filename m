From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix internal PDF viewer on Electron 40
Date: Sat, 30 May 2026 17:09:56 +0000
Message-ID: <525772.rc3329051188@nixpkgs.nixlore.dev>
In-Reply-To: <525772.rc3328786049@nixpkgs.nixlore.dev>
References: <525772@nixpkgs.nixlore.dev> <525772.rc3328786049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525772#discussion_r3329051188
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -87,10 +88,22 @@ let
> [...]
>        runHook preInstall
>        mkdir -p $out/bin
> +
> +      # Obsidian registers its app:// scheme without `corsEnabled`. Since Electron
> +      # 40.9.3 / 39.8.10 (electron/electron#51152) cross-origin app:// fetches are
> +      # rejected unless the scheme is CORS-enabled, which breaks the internal PDF
> +      # viewer. Patch the registration to add `corsEnabled`; the app:// handler
> +      # already responds with `Access-Control-Allow-Origin: *`.

@w-lfchen Done, ready for re-review!

> also, how is appimage relevant here? we don't use it

It was mentioned in the issue, I wanted to understand why it worked and our version didn't.
