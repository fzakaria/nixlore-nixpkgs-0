From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins: Clean-up builder, to extendMkDerivation, use patched manifest
Date: Tue, 28 Jul 2026 20:45:09 +0000
Message-ID: <546416.rc3669050273@nixpkgs.nixlore.dev>
In-Reply-To: <546416.rc3661093956@nixpkgs.nixlore.dev>
References: <546416@nixpkgs.nixlore.dev> <546416.rc3661093956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546416#discussion_r3669050273
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -4,64 +4,74 @@
> [...]
> -      ${lib.getExe zip} \
> -        $out/share/${finalAttrs.pname}.ndp \
> -        plugin.wasm \
> -        manifest.json
> -      popd
> -      rm -r $out/bin
> -    '';
> +      postBuild = ''

I tried that but the way the Go builder is setup it breaks since a Bash function is not defined
