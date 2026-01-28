From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: init at 0.1.1-beta
Date: Wed, 28 Jan 2026 07:12:06 +0000
Message-ID: <484301.rc2735161287@nixpkgs.nixlore.dev>
In-Reply-To: <484301.rc2732229757@nixpkgs.nixlore.dev>
References: <484301@nixpkgs.nixlore.dev> <484301.rc2732229757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484301#discussion_r2735161287
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    python3Packages.pygments
> +  ];
> +
> +  buildInputs = [
> +    coreutils
> +    nix-prefetch-darcs
> +    nix-prefetch-git
> +    nix-prefetch-pijul

> hmm... aren't these 4 pkgs only have `bin` in output? if they are indeed needed in check phase maybe wrapProgram should happen right in install phase (i think)

In his tests he might call a function that calls one of these binaries. They aren't a runtime dependencies for no reason, they are probably used to implement some functionality of this tool.

But apparently this is not the case since tests seem to pass.
