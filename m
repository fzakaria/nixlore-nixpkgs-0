From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 01 Sep 2026 21:47:08 +0000
Message-ID: <552696.rc3908722952@nixpkgs.nixlore.dev>
In-Reply-To: <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3908722952
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
> +  };
> +
>    meta = {
> -    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.tag}";
>      description = "Command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";
> -    homepage = "https://github.com/maurosoria/dirsearch";
> +    homepage = finalAttrs.src.meta.homepage;

Please keep both attributes as-is, it's useful to be able to open an URL by clicking (or keyboard binding) without evaluation.
