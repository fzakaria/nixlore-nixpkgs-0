From: "HeroGamers" <HeroGamers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 9.1 -> 9.2
Date: Thu, 11 Sep 2025 12:35:03 +0000
Message-ID: <441821.rc2340629134@nixpkgs.nixlore.dev>
In-Reply-To: <441821.rc2337491012@nixpkgs.nixlore.dev>
References: <441821@nixpkgs.nixlore.dev> <441821.rc2337491012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441821#discussion_r2340629134
X-GitHub-Login: HeroGamers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -21,21 +20,25 @@
> [...]
> -    hash = "sha256-DIkxr9yD6yvziO8XHi0jt80189bXueRxmSFyq2LM0cg=";
> +    url = "https://my.hex-rays.com/dashboard/download-center/installers/release/${version}/ida-free";
> +    hash = "sha256-CQm9phkqLXhht4UQxooKmhmiGuW3lV8RIJuDrm52aNw=";
> +    message = ''
> +      This file must be downloaded from Hex-Rays' website.
> +      You need to create a (free) account to access the download.
> +      You can then add the file to your Nix store with:
> +      nix-prefetch-url file://\$PWD/${name}

That makes sense - I mostly added the message in order to let people know that they have to make an account to download it.

Anyway, in my attempt to remove the message from the commit, I amended the commit wrong - but it should be fixed now. I think the force push of the branch closed the PR though (since I wanted to keep the change to a single commit).
