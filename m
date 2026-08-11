From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Tue, 11 Aug 2026 19:49:02 +0000
Message-ID: <551146.rc3761205544@nixpkgs.nixlore.dev>
In-Reply-To: <551146.rc3760460772@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.rc3760460772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3761205544
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  depsBuildBuild = [ pkg-config ];
> +
> +  buildInputs = [
> +    zlib
> +  ]
> +  ++ lib.optionals finalAttrs.doCheck [
> +    boost

that was a mistake from my end, I should have added it to `checkInputs` instead of using `buildInputs` for it as it's only needed for tests.
pushed the changes
