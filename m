From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: fix deep cloning from tag reference when not leaving `.git`
Date: Sun, 06 Dec 2026 05:32:25 +0000
Message-ID: <589603.rc4815319497@nixpkgs.nixlore.dev>
In-Reply-To: <589603.rc4772539924@nixpkgs.nixlore.dev>
References: <589603@nixpkgs.nixlore.dev> <589603.rc4772539924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589603#discussion_r4815319497
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -180,6 +180,12 @@ checkout_hash(){
>          hash=$(hash_from_ref "$ref")
>      fi
>  
> +    local refspec="$hash"
> +    # If "$ref" is a tag, still fetch that ref so that `git cat-file` won't fail.
> +    if [[ "$ref" =~ ^refs/tags ]]; then

Thank you for explaining!

Just learned that the `=` string comparison in Bash actually treat its right hand side as a glob.
