From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 16 Nov 2026 11:34:36 +0000
Message-ID: <570031.rc4585199104@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4585199104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-pZtZiKBaG5G8+Sx2r2Zd9bA8JyykJQMTvYxiAcMdbJU=";
> +  };
> +
> +  patches = [
> +    ./cmake-deps.patch
> +    ./include-cstdint.patch
> +  ];

Putting the version, hash closer to each other makes diff hunks of version bumps smaller and reduces the chance of keeping old not applying anymore patches in the expression. Move the `strictDeps` & `__structuredAttrs` below the patches.
