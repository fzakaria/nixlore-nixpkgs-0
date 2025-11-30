From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workset: init at 0.2.1
Date: Sun, 30 Nov 2025 11:26:40 +0000
Message-ID: <465445.rc2573597494@nixpkgs.nixlore.dev>
In-Reply-To: <465445.patch.8df9ab7ee35d@nixpkgs.nixlore.dev>
References: <465445@nixpkgs.nixlore.dev> <465445.patch.8df9ab7ee35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465445#discussion_r2573597494
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "fossable";
> +    repo = "workset";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-QPptJEeeyylSyC6RA1yRSPF7M81AGop/NYHJsTHFwkw=";
> +  };
> +

You have to either patch git command with an absolute path, or wrap the resulting binary. Git is just happen to be available on NixOS, but we should not rely on that.

https://github.com/fossable/workset/blob/d0ddd7357665e7e333f6d9bf47f54698a96dceab/src/main.rs#L145
