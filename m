From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 13:57:07 +0000
Message-ID: <438249.rc2310237669@nixpkgs.nixlore.dev>
In-Reply-To: <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev> <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#discussion_r2310237669
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    alsa-lib
> +  ];
> +  ldflags = [
> +    "-X 'github.com/0xzer0x/go-pray/internal/version.version=${finalAttrs.version}'"
> +    "-X 'github.com/0xzer0x/go-pray/internal/version.buildCommit=${finalAttrs.version}'"

Is this useful? We're setting the commit to a version string. You can actually get the commit hash, but I wouldn't recommend it, it's a bit messy.
