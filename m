From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 13:26:31 +0000
Message-ID: <483099.rc2746277657@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2745382215@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2745382215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746277657
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,328 @@
> [...]
> -    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      license = lib.licenses.agpl3Only;
> -    platforms = [
> -      "x86_64-linux"
> -      "x86_64-darwin"
> -      "aarch64-darwin"
> -    ];
> +    platforms = firefox-esr-140-unwrapped.meta.platforms;

Seeing as `firefox-esr` has `platforms = lib.platforms.unix` I think changing `zotero`'s to `lib.platforms.linux ++ lib.platforms.darwin` is OK.
