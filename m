From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Thu, 29 Oct 2026 13:38:53 +0000
Message-ID: <523922.rc4413009544@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc4412701487@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc4412701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4413009544
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-ps-rs/package.nix b/pkgs/by-name/gi/git-ps-rs/package.nix
> @@ -9,16 +9,17 @@
> [...]
> -    owner = "uptech";
> -    repo = "git-ps-rs";
> -    rev = finalAttrs.version;
> -    hash = "sha256-4lk6AHquWKgDk0pBaswbVShZbUDA3wO6cPakhrvrwac=";
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "git://git.drewdeponte.com/git-ps-rs.git";

> the arch repo also uses the github repo from `drewdeponte` instead of `uptech`. im not sure but i assume the repo got moved from `uptech` to `drewdeponte` (probably because he _RAN_ uptech based on [his site](https://drewdeponte.com/) and it was probably his project and not uptechs) which then deleted all his github repos.
> 
> all just my best guesses tho

What I can confirm is that repo indeed moved ([Internet Archive captured the redirect](https://web.archive.org/web/20241123095019/https://github.com/uptech/git-ps-rs)), although I suggest contacting the upstream author on what happened. I consider this resolved for now.
