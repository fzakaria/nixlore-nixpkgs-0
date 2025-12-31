From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Wed, 31 Dec 2025 13:33:32 +0000
Message-ID: <475372.rc2655410670@nixpkgs.nixlore.dev>
In-Reply-To: <475372.rc2655188053@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev> <475372.rc2655188053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#discussion_r2655410670
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/service.nix b/pkgs/by-name/re/redlib/service.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = {
> +    process.argv = [
> +      ""
> +      "${lib.getExe cfg.package} ${args}"

but.. how?

What does passing the empty string to `argv[1]` and the string `${pkgs.blah}/bin/blah  some-args` as `argv[1]` even mean?

Something very funky is going on here no? `""` is not a valid  execcutable and neither is `"/nix/store-xx/bin/blah args"` (notice the space).

I'm not sure how to read this.
