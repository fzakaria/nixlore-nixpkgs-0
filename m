From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] audiobookshelf: reduce closure size
Date: Thu, 22 Oct 2026 14:58:33 +0000
Message-ID: <576710.rc4349917305@nixpkgs.nixlore.dev>
In-Reply-To: <576710.rc4336510158@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev> <576710.rc4336510158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710#discussion_r4349917305
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
> @@ -60,6 +74,18 @@ buildNpmPackage (finalAttrs: {
>      "nixpkgs"
>    ];
>  
> +  preInstall = ''
> +    rm -r \

the `disallowedReferences` is a good smell test to ensure this is not at least pure bitrot. But i feel a `shopt -s globstar` approach would be a lot more readable

EDIT: that applies to the `find`
