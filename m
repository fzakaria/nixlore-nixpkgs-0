From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reef: init at 0.2.0
Date: Wed, 18 Feb 2026 15:58:33 +0000
Message-ID: <491368.rc2823097006@nixpkgs.nixlore.dev>
In-Reply-To: <491368.rc2820269617@nixpkgs.nixlore.dev>
References: <491368@nixpkgs.nixlore.dev> <491368.rc2820269617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491368#discussion_r2823097006
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "reef";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FP7cnqYIICb4JCYk9ytvSp4yxW+xW2SUVqhELdTGLZQ=";
> +  };
> +
> +  cargoHash = "sha256-UmazwJqsWXQK3bniDLyNCLXHrgrF3iHRPugOAkRzhv8=";
> +
> +  postInstall = ''

Generally more idiomatic. Fewer failure modes. `install` handles parent directory creation, file permissions, and copy in a single swoop. You'd need to add a `chmod` command to your `mkdir`+`cp` to achieve the same effect.
