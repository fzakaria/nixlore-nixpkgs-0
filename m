From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Mon, 24 Nov 2025 11:53:36 +0000
Message-ID: <455502.rc2556012960@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2556012960
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    owner = "nodejs";
> +    repo = "corepack";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AE2tDeDs1wzDdTrkG/ic2ydQC8G2wcaKD6s7ec7p+Ew=";
> +  };
> +
> +  patches = [
> +    ./use-builtin-sqlite.patch

```suggestion
    # The build fails with better-sqlite3, but we can use the built-in sqlite module on Node.js 22 and above.
    ./use-builtin-sqlite.patch
```
or similar
