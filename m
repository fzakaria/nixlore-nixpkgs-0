From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.6 -> 0.0.11
Date: Sat, 13 Sep 2025 04:04:32 +0000
Message-ID: <442446.rc2345873830@nixpkgs.nixlore.dev>
In-Reply-To: <442446.patch.3289fc5ed888@nixpkgs.nixlore.dev>
References: <442446@nixpkgs.nixlore.dev> <442446.patch.3289fc5ed888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442446#discussion_r2345873830
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -2,25 +2,37 @@
> [...]
> +
> +  npmDepsHash = "sha256-tI8s3e3UXE+wV81ctuRsJb3ewL67+a+d9R5TnV99wz4=";
> +
> +  nativeBuildInputs = [
> +    jq
> +  ];
> +
> +  preConfigure = ''

Thanks for the update! From the build logs it’s clear that node-pty fails to compile on Darwin with Node.js 22, so removing it from package.json does seem necessary.
However, with the current approach the package still doesn’t build successfully on Darwin. It looks like further adjustments are needed to make the Darwin build work.
Unfortunately I don’t have a Darwin machine to debug this myself, so someone with access may need to investigate the remaining build issues.
