From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:27:22 +0000
Message-ID: <588386.rc4576176970@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576176970
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,203 @@
> [...]
> +  buildPackages,
> +  targetPackages,
> +  # for testing
> +  callPackage,
> +
> +  # Parameters
> +  version,
> +  hash,

i wonder if it might be better to inherit `src` so that you could also easily point at a `fetchFromGitHub` on some arbitrary github.com/golang/go commit for testing? i don't much care, up to you, just a possibility i thought about when looking at this.
