From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.1 -> 0.9.9
Date: Wed, 16 Sep 2026 16:50:43 +0000
Message-ID: <563589.rc4028538374@nixpkgs.nixlore.dev>
In-Reply-To: <563589.patch.c33c4d684d4f@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev> <563589.patch.c33c4d684d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589#discussion_r4028538374
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
> @@ -46,20 +49,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  postPatch = ''
> +    # The generated Vala C code includes headers that require these dependencies.
> +    substituteInPlace src/meson.build \
> +      --replace-fail 'vala_deps = [' \
> +        "vala_deps = [declare_dependency(compile_args: run_command('pkg-config', '--cflags', 'appstream', 'flatpak', check: true).stdout().strip().split()),"
> +  '';

This seems like something upstream should do something about. Also, could be `[appstream_dep, flatpak_dep]`?
