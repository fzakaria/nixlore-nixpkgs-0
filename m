From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:51:57 +0000
Message-ID: <467970.rc2591146193@nixpkgs.nixlore.dev>
In-Reply-To: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev> <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#discussion_r2591146193
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch-git/package.nix b/pkgs/by-name/ni/nix-prefetch-git/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bash ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -vD ${../../../build-support/fetchgit/nix-prefetch-git} $out/bin/$name;
> +    wrapProgram $out/bin/$name \

The install command uses `$name` which will expand to "nix-prefetch-git-1.0.0" (pname-version), but the binary should be named "nix-prefetch-git".

Change `$name` to `$pname` to get the correct binary name without the version suffix.
```suggestion
    install -vD ${../../../build-support/fetchgit/nix-prefetch-git} $out/bin/$pname;
    wrapProgram $out/bin/$pname \
```
