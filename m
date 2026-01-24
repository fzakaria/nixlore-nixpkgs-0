From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Sat, 24 Jan 2026 00:17:40 +0000
Message-ID: <482746.rc2723244792@nixpkgs.nixlore.dev>
In-Reply-To: <482746.rc2723145653@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev> <482746.rc2723145653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#discussion_r2723244792
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
> @@ -2,28 +2,66 @@
> [...]
> +    (lib.cmakeBool "ADA_USE_SIMDUTF" true)
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
>    ];
>  
> +  passthru = {
> +    updateScript = nix-update-script { };
> +

IIUC without it you rely on repology.org (which is fine, but adding it seems easy enough)

https://github.com/NixOS/nixpkgs/blob/ba617574108ea6eed171064cbd6b82d86f093d6b/pkgs/README.md?plain=1#L928
