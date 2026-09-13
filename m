From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 18:19:18 +0000
Message-ID: <559642.rc4000453017@nixpkgs.nixlore.dev>
In-Reply-To: <559642.rc4000192437@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.rc4000192437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000453017
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -12,15 +12,19 @@
> [...]
> +      owner = "git-pages";
> +      repo = "git-pages";
> +      rev = "017649481612cfe12b6127ac8cac3afdcd7ab796";
> +      hash = "sha256-QUtWbPQzyiRN1wSlekoly4H8cTKvUP/egLAc+mBQOk8=";
> +    })
> +    // {
> +      tag = "0.9.1-unstable-2026-08-27";
> +    };

Yes it doesn't exist, but removing the tag attribute will cause an eval failure. I'll add a comment to explain that. 

As for why I set it to a non-existent tag, it's just because in this case tag isn't important but rev is. And it will be confusing if tag is set to something valid.
