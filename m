From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sun, 21 Dec 2025 17:53:32 +0000
Message-ID: <471079.rc2637993822@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc2637270964@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc2637270964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2637993822
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
> @@ -0,0 +1,38 @@
> [...]
> +      priority = (ark.meta.priority or lib.meta.defaultPriority) - 1;
> +    };
> +  }
> +  ''
> +    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
> +      --prefix "R_HOME" ":" "${R}/lib/R" \
> +      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE" \
> +  ''

Hi! Thank you so much for the feedback and idea. However, I think we should make this more generic since ark is compatible to any software implementing [Jupyter Kernel](https://docs.jupyter.org/en/latest/projects/kernels.html), not limited to Jupyter Notebook (I packaged ark to use with [Zed Editor REPL](https://zed.dev/docs/repl)).

Running `ark --install` would create a kernel spec at `~/.local/share/jupyter/kernels/ark/kernel.json` which is under the user's home folder, can be read by any Jupyter kernel application.

I've used similar package: Deno, a JS/TS run time [which also implementing Jupyter Kernel](https://docs.deno.com/runtime/reference/cli/jupyter/). As [Deno package on nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/deno/package.nix) doesn't do anything with the kernel spec, I need to run `deno jupyter --install` which also install the kernel spec at `~/.local/share/jupyter/kernels/deno/kernel.json`. The kernel also points to the Deno binary in a specific nix store, which mean I need to re-install kernel spec every time Deno package has been update. So my current workaround is updating the kernel spec manually to use the latest binary symlink in `/etc/profiles/per-user/<user>/bin/`.

Not sure if there is a better way to do this, or at least document it, but I think it is most important to make ark generic.
