From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 09:19:20 +0000
Message-ID: <504523.rc3020850541@nixpkgs.nixlore.dev>
In-Reply-To: <504523.rc3020736742@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.rc3020736742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r3020850541
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    ln -s base91 $out/bin/b91enc
> +    ln -s base91 $out/bin/b91dec
> +
> +    out_dir=$(find . -path "*/build/base91-cli-*/out" -maxdepth 6 | head -1)

Fixed: moved `-maxdepth 6` before `-path` in the `find` invocation.
