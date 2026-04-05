From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 06:31:16 +0000
Message-ID: <506869.rc3036486465@nixpkgs.nixlore.dev>
In-Reply-To: <506869.rc3036450162@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.rc3036450162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3036486465
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/gnames/gnparser/ent/version.Version=${version}"
> +  ];
> +
> +  doCheck = false;

Good catch, actually there is no need to disable the checks here.

I was also thinking about doing a manual smoke test on the binary, e.g. passing it a simple one-liner text file and see if it can extract a name… but then again relying on upstream tests is probably the cleanest thing to do.
