From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 12:37:40 +0000
Message-ID: <436676.rc2303804699@nixpkgs.nixlore.dev>
In-Reply-To: <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303804699
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "bggRGjQaUbCoE";
> +      repo = "PiliPlus";
> +      inherit rev;
> +      hash = "sha256-ia+qN3Oa8R7ZPN/IETedESv1+cSXKQOo158is0m/JJM=";
> +    };

If you're using the rev instead of the hash because you'd like access to the commit ID in the derivation, consider doing something this:

https://github.com/NixOS/nixpkgs/blob/be67eb0d5c7fcd482b78f0588f344c4b88e83046/pkgs/by-name/al/alist/package.nix#L17-L32
