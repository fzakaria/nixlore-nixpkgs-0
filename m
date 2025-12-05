From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Fri, 05 Dec 2025 14:06:23 +0000
Message-ID: <445739.rc2592814603@nixpkgs.nixlore.dev>
In-Reply-To: <445739.rc2526477028@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.rc2526477028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2592814603
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  sqlite,
> +  zstd,
> +}:
> +
> +let
> +  # separate components of bbox
> +  # https://www.bbox.earth/#components
> +  components = [

Here are the size of each individual output on my machine:

output | size
--- | ---
out |  39.63 MiB 
asset|   18.12 MiB
feature |  23.73 MiB
map |  17.95 MiB 
processes |   17.56 MiB 
routing|  21.64 MiB 
tile|  34.95 MiB

I do like when the default output is not too much bloated, but here, splitting in different outputs seems to not be that worthy. It's even a bit confusing, because if you select 3 of them, it will actually take *more* space than the `out`. 

So indeed, I'd vote to keep only one output in that case.
