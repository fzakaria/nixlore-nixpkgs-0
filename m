From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 14 Aug 2026 00:49:07 +0000
Message-ID: <550041.rc3780195548@nixpkgs.nixlore.dev>
In-Reply-To: <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev> <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#discussion_r3780195548
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    owner = "MediaHarbor";
> +    repo = "mediaharbor";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-XGND7sT099xg9lObtYiv4MTLsgZxoiUC1r9V7crxrt8=";
> +  };
> +
> +  __structuredAttrs = true;
> +  LIBGIT2_NO_VENDOR = true;

When `structuredAttrs = true`, attributes that are not within the `env` block become just normal Bahs variables, not environment variables. So currently this isn't doing anything.
```suggestion
  env.LIBGIT2_NO_VENDOR = true;
```
