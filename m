From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Sat, 25 Oct 2025 15:13:05 +0000
Message-ID: <455383.rc2462904281@nixpkgs.nixlore.dev>
In-Reply-To: <455383.patch.d0e571d973c8@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev> <455383.patch.d0e571d973c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#discussion_r2462904281
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
> @@ -0,0 +1,174 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlags = [ "-vv" ];
> +
> +  makeWrapperArgs =
> +    lib.optional (!withReexec) "--set NIXOS_REBUILD_REEXEC_ENV 1"

I know this looks a clever way to avoid having this as a build constant, but the reason we had this is because we can run `nixos-rebuild-ng` without building it (by running `nix-shell -A nixos-rebuild-ng.devShell && python -m nixos_rebuild`) and this is nice for hacking new features.

Now if you do the same this will try to re-exec instead so you can really hack new things, unless you remember to pass `--no-reexec` flag.
