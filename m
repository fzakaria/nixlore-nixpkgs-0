From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 19:38:27 +0000
Message-ID: <559642.rc4000654664@nixpkgs.nixlore.dev>
In-Reply-To: <559642.rc4000192437@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.rc4000192437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000654664
X-GitHub-Login: jfly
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

Ohh, is the eval failure because of this line below?

```console
    changelog = "https://codeberg.org/git-pages/git-pages/releases/tag/${finalAttrs.src.tag}";
```

If it is, getting it to eval this way feels wrong: this is just going to generate a bogus link, not an actual changelog.
