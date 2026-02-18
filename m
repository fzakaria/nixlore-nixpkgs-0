From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reef: init at 0.2.0
Date: Wed, 18 Feb 2026 04:19:03 +0000
Message-ID: <491368.rc2820269617@nixpkgs.nixlore.dev>
In-Reply-To: <491368.patch.85078952dc51@nixpkgs.nixlore.dev>
References: <491368@nixpkgs.nixlore.dev> <491368.patch.85078952dc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491368#discussion_r2820269617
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

nit: consider using the more idiomatic `install -Dm644`, e.g.
```nix
postInstall = ''
  install -Dm644 fish/functions/*.fish -t $out/share/fish/vendor_functions.d/
  install -Dm644 fish/conf.d/reef.fish -t $out/share/fish/vendor_conf.d/
'';
```
