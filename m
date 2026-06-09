From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Tue, 09 Jun 2026 08:21:24 +0000
Message-ID: <527886.rc3378990238@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3378990238
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    repo = "texlyre";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-aBGhTJS/UDcWOhzP4HtIQO5ZjNGXTj3oPLje65HIhe4=";
> +  };
> +
> +  npmDepsHash = "sha256-davqKXgSwjPM0QQ/moo5sjh7e9wVXjH30SrFC4opmuQ=";
> +
> +  configurePhase = ''

After applying suggestions, all of this can be moved to a `postPatch`:

```nix
  postPatch = ''
    sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json

    substituteInPlace texlyre.config.ts \
      --replace-fail "baseUrl: '/texlyre/'" "baseUrl: '${baseUrl}'"

    # disable downloading assets
    substituteInPlace scripts/setup-assets.cjs \
      --replace-fail "await downloadCoreAssets();" ""

    npm run generate:configs
  '';
```

The `npm` line could be moved to a `postConfigure` or `preBuild`, but that's up to your discretion.
