From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.1 -> 0.9.9
Date: Wed, 16 Sep 2026 17:13:18 +0000
Message-ID: <563589.rc4028733273@nixpkgs.nixlore.dev>
In-Reply-To: <563589.rc4028538374@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev> <563589.rc4028538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589#discussion_r4028733273
X-GitHub-Login: schembriaiden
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

I will open an issue upstream, I didn't have an account to open an issue so I didn't, but I just created one so I will link it here:

https://gitlab.gnome.org/World/bazaar/-/work_items/1878
