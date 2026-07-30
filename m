From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 13:46:36 +0000
Message-ID: <544735.rc3683193871@nixpkgs.nixlore.dev>
In-Reply-To: <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev> <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#discussion_r3683193871
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/lib/flatpak-deno-generator
> +    cat << EOF > $out/bin/flatpak-deno-generator
> +    #!${runtimeShell}
> +    ${lib.getExe deno} -RN -W=. $out/lib/flatpak-deno-generator/src/main.ts "\$@"
> +    EOF

It's usually better to use `makeBinaryWrapper` instead of writing a custom wrapper script. See https://github.com/NixOS/nixpkgs/blob/eb6a816f78914717ca2b55591d6582df97523b86/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh#L15-L38

For example:
```bash
makeWrapper ${lib.getExe deno} "$out/bin/flatpak-deno-generator" \
  --add-flag -RN \
  --add-flag -W=. \
  --add-flag "$out/lib/flatpak-deno-generator/src/main.ts"
```
