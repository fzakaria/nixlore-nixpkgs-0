From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: 0.12.5 -> 0.13.0
Date: Wed, 07 Jan 2026 17:16:13 +0000
Message-ID: <474524.rc2669325475@nixpkgs.nixlore.dev>
In-Reply-To: <474524.rc2659707359@nixpkgs.nixlore.dev>
References: <474524@nixpkgs.nixlore.dev> <474524.rc2659707359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474524#discussion_r2669325475
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -42,39 +56,69 @@
> [...]
> +    hash = "sha256-yRQMk9STf9/bykWauoZVh6CY95A0VfgC5xuHi8a87g4=";
>      fetchSubmodules = true;
> +
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse --abbrev-ref HEAD > $out/BRANCH
> +      git rev-parse --short HEAD > $out/COMMIT

can you also eliminate abbrev-ref?
