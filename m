From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Sat, 30 Aug 2025 13:42:24 +0000
Message-ID: <438249.rc2311948090@nixpkgs.nixlore.dev>
In-Reply-To: <438249.rc2310876908@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev> <438249.rc2310876908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#discussion_r2311948090
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "0xzer0x";
> +    repo = "go-pray";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wwTAwiO1XONxd6NPXKjzu5B7R211xAgBGPPAvQwOp8I=";
> +    # NOTE: Required for setting version commit and build time
> +    leaveDotGit = true;

It's actually the `leaveDotGit` option by itself that we try to avoid in nixpkgs, since it tends to make packages non-reproducible (see e.g. https://github.com/NixOS/nixpkgs/issues/8567). Especially if it's only used to get a date. We generally just don't put build dates, since they also render the package non-reproducible.

`SOURCE_DATE_EPOCH` should be automatically set by the nixpkgs sdenv, however in this case it it isn't, see https://github.com/NixOS/nixpkgs/pull/256270. However fixing that here is not worth rendering this package non-reproducible.
