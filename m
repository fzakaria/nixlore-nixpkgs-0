From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:51:59 +0000
Message-ID: <467970.rc2591146317@nixpkgs.nixlore.dev>
In-Reply-To: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev> <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#discussion_r2591146317
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch-darcs/package.nix b/pkgs/by-name/ni/nix-prefetch-darcs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bash ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -vD ${../../../build-support/fetchdarcs/nix-prefetch-darcs} $out/bin/$name;
> +    wrapProgram $out/bin/$name \

The wrapProgram command uses `$name` which will expand to "nix-prefetch-darcs-1.0.0", but should reference "nix-prefetch-darcs" to match the actual binary name.

Change `$name` to `$pname` (this should be changed together with the install command on line 24).
```suggestion
    install -vD ${../../../build-support/fetchdarcs/nix-prefetch-darcs} $out/bin/$pname;
    wrapProgram $out/bin/$pname \
```
