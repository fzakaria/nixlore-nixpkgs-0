From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Thu, 26 Feb 2026 18:32:02 +0000
Message-ID: <473544.rc2860668343@nixpkgs.nixlore.dev>
In-Reply-To: <473544.patch.49229b4b762a@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.patch.49229b4b762a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2860668343
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
> @@ -7,22 +7,28 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "superfly";
>      repo = "flyctl";
>      rev = "v${version}";
>      leaveDotGit = true;
> -    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
> +    postFetch = ''

Unless you're planning to backport it to stable it's easier to use the newly added `postCheckout`. You don't need `leaveDotGit` in that case and it also takes care of deleting `.git` directories so no need for `find ... rm`.
