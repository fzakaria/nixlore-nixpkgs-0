From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Fri, 09 Oct 2026 23:53:07 +0000
Message-ID: <572279.rc4235481839@nixpkgs.nixlore.dev>
In-Reply-To: <572279.rc4235234458@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.rc4235234458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4235481839
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -1,41 +1,79 @@
> [...]
> +    "--skip"
> +    "cases::intercept_posix::execvp_interception"
> +    "--skip"
> +    "cases::intercept_posix::execvpe_interception"
> +    "--skip"
> +    "cases::intercept_posix::posix_spawnp_interception"
> +
> +    # sandbox /bin/sh is static busybox, LD_PRELOAD can't see its children

yes, /bin/sh is a statically linked shell from busybox (which nix sandbox uses). Those 4 tests basically run a shell command (by calling popen/system).

Bear preloads its hooks via LD_PRELOAD (one of its interception modes), but LD_PRELOAD does nothing for statically linked /bin/sh, then bear expects some events produced by children processes of this shell command.

On normal distros (as bear tests think), /bin/sh is dynamically linked, so bear's interposer hooks everything including children.

But inside nix sandbox /bin/sh isn't hooked, but child shell command hooked, and test expects the event from the hook inside /bin/sh - the one reporting sh's exec of the child command - and that hook was never loaded - and fails.
