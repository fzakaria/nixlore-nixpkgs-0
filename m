From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lofreq: init at 2.1.5
Date: Mon, 25 Aug 2025 21:39:11 +0000
Message-ID: <436891.rc2299198572@nixpkgs.nixlore.dev>
In-Reply-To: <436891.rc2299160899@nixpkgs.nixlore.dev>
References: <436891@nixpkgs.nixlore.dev> <436891.rc2299160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436891#discussion_r2299198572
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lofreq/package.nix b/pkgs/by-name/lo/lofreq/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = pname;
> +    tag = "v${version}";
> +    hash = "sha256-dA2B3dCD6LbJ1hS87XVR442GJc2B4WhcO1PJV4fNWmM=";
> +
> +    postFetch = ''
> +      # just .tar.gz'd tag archives -- too large for no use with keeping
> +      rm -rf dist
> +    '';

dist contains the source code of every single tag -- would like to avoid putting those 14MiB into the nix store
