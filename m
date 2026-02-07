From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: 0.4.9 -> 0.4.13
Date: Sat, 07 Feb 2026 09:18:33 +0000
Message-ID: <487885.rc2777311494@nixpkgs.nixlore.dev>
In-Reply-To: <487885.patch.cab6373519a6@nixpkgs.nixlore.dev>
References: <487885@nixpkgs.nixlore.dev> <487885.patch.cab6373519a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487885#discussion_r2777311494
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -1,23 +1,25 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-aJ2QuMbUM/beMD8b62AqzTNljQ8RtBNOSvj9nJfRXbA=";
>    };
>  
> -  cargoHash = "sha256-Ewtge3yaegzZM4DgUXSquyJM7xcpmSp6lLmMrfrgy4Y=";
> +  cargoHash = "sha256-vGvpjRJr4ez322JWUwboVml22vnRVRlwpZ9W4F5wATA=";
>  
> +  nativeBuildInputs = [ mold ];

You can make this optional for x86_64-linux since:

1. Microfetch successfully build and runs on aarch64-linux (and possibly Riscv in the future)
2. It's only enabled by default for x86_64-linux in Microfetch's build tree
