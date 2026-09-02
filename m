From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 02 Sep 2026 17:12:05 +0000
Message-ID: <557438.rc3916706157@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3916159384@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3916159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3916706157
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };

You need to do something like:

```
  upbrr = super.upbrr.overrideAttrs (oa: {
    passthru.frontend = oa.passthru.frontend.overrideAttrs (...);
  });
```

I guess it means having to patch `src` in two places.

My main point is more about using `passthru` rather than top-level attribute, if you feel strongly about overrideability.
