From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix-vst: init at 0.5
Date: Fri, 24 Apr 2026 06:51:47 +0000
Message-ID: <512511.rc3135954878@nixpkgs.nixlore.dev>
In-Reply-To: <512511.rc3134456581@nixpkgs.nixlore.dev>
References: <512511@nixpkgs.nixlore.dev> <512511.rc3134456581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512511#discussion_r3135954878
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix-vst/package.nix b/pkgs/by-name/gu/guitarix-vst/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-SuKPTdYt9sFAZGFsf5P6nl4lzTOirOTOeRoCJEMH76w=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    coreutils
> +    ncurses

My bad, I was trying to fix 
```
guitarix-vst> /nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash: line 1: arch: command not found
guitarix-vst> /nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash: line 1: arch: command not found
```
But adding coerultils wasn't enough, so I removed it and added a postpatch to replace this.
