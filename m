From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-frontend: init at 2.0.1
Date: Thu, 12 Nov 2026 16:16:49 +0000
Message-ID: <579641.rc4553083443@nixpkgs.nixlore.dev>
In-Reply-To: <579641.rc4543900995@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev> <579641.rc4543900995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641#discussion_r4553083443
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
> @@ -16,13 +16,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        pname
>        version
>        src
>        sourceRoot
> +      patches
>        ;
>  
>      fetcherVersion = 4;

`fetcherVersion` 5 didn't help. Darwin fetched the same 609 packages. The v4 and v5 stores match apart from the version file. So I made `gradient-frontend` Linux-only and inherited `platforms` from ``gradient``. Separately, I removed the architecture patch. The hash doesn't change without it.
