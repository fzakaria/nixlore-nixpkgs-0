From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 13:52:31 +0000
Message-ID: <438249.rc2310223256@nixpkgs.nixlore.dev>
In-Reply-To: <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev> <438249.patch.f24dc4fb6cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#discussion_r2310223256
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    alsa-lib
> +  ];
> +  ldflags = [
> +    "-X 'github.com/0xzer0x/go-pray/internal/version.version=${finalAttrs.version}'"
> +    "-X 'github.com/0xzer0x/go-pray/internal/version.buildCommit=${finalAttrs.version}'"
> +    "-X 'github.com/0xzer0x/go-pray/internal/version.buildTime=1970-01-01T00:00:00Z'"

Using SOURCE_EPOCH would probably be more useful here. See https://reproducible-builds.org/docs/source-date-epoch/

But we can also just not set it at all, I guess?
