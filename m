From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix internal PDF viewer on Electron 40
Date: Sat, 30 May 2026 13:13:52 +0000
Message-ID: <525772.rc3328786049@nixpkgs.nixlore.dev>
In-Reply-To: <525772.patch.d54367545e93@nixpkgs.nixlore.dev>
References: <525772@nixpkgs.nixlore.dev> <525772.patch.d54367545e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525772#discussion_r3328786049
X-GitHub-Login: w-lfchen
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

please update the comment such that it simply refers to this pr and contains a short notice under which conditions the patch can be removed, this description is not relevant in code imo
