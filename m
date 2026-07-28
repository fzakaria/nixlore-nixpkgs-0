From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 28 Jul 2026 23:59:02 +0000
Message-ID: <491344.rc3670005051@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670005051
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    repo = "Vortex";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-d27HT1w5NlQ4eS5OcotlNmimGbhDV3kCz34J/qHxUD8=";
> +  };
> +
> +  patches = [
> +    # Backport the upstream fix that makes API type generation reproducible.
> +    (fetchpatch {

Tip: sometimes giving a patch a `name` can avoid the need for a comment. It also makes its store path and build logs more readable.


E.g. using the commit message summary:
```nix
    (fetchpatch {
      name = "Check-in-openapi-schema-for-v3-API.patch";
```

Or writing our own name, which emphasizes why _we_ want this patch:

```suggestion
    (fetchpatch {
      name = "Make-openapi-v3-schema-reproducible.patch";
```

_(not blocking, just a suggestion for fetching patches in general)_
