From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Thu, 03 Sep 2026 18:11:18 +0000
Message-ID: <554366.rc3927352131@nixpkgs.nixlore.dev>
In-Reply-To: <554366.rc3917423626@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.rc3917423626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3927352131
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -4,34 +4,50 @@
> [...]
> +      owner = "git-pages";
> +      repo = "git-pages";
> +      rev = "017649481612cfe12b6127ac8cac3afdcd7ab796";
> +      hash = "sha256-QUtWbPQzyiRN1wSlekoly4H8cTKvUP/egLAc+mBQOk8=";
> +    })
> +    // {
> +      tag = "0.9.1-unstable-2026-08-27";
> +    };

Ehh, sure, but can't you just make an override for ngi-nix infra? I don't understand why we would use a commit that is not a tagged release in nixpkgs for the sake of pulling in a new feature. If there was a security reason, then obviously go ahead, but I don't feel like we would want this. Also, please do it properly if you really want to do this, so by not specifying a "tag", etc.
