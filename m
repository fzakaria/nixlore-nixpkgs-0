From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 16:36:49 +0000
Message-ID: <510425.rc3176912302@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3176091870@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3176091870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176912302
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      lib.makeLibraryPath [
> +        libGL
> +        vulkan-loader
> +        wayland
> +      ]
> +    }" $out/bin/pandora_launcher
> +  '';
> +

Huh, I think I didn't have a `versionCheckHook` because the program actually doesn't report any:
```ShellSession
$ /nix/store/01va2glmwm2r7n5hsywlvq70iq3xzq56-pandora-launcher-unwrapped-5.0.2/bin/pandora_launcher --version
error: unexpected argument '--version' found

Usage: pandora_launcher [OPTIONS]

For more information, try '--help'.

$ /nix/store/01va2glmwm2r7n5hsywlvq70iq3xzq56-pandora-launcher-unwrapped-5.0.2/bin/pandora_launcher --help
Usage: pandora_launcher [OPTIONS]

Options:
      --run-instance <RUN_INSTANCE>  Instance to launch, instead of opening the launcher
  -h, --help                         Print help
```
