From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Thu, 16 Apr 2026 10:56:15 +0000
Message-ID: <501666.rc3092658697@nixpkgs.nixlore.dev>
In-Reply-To: <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
References: <501666@nixpkgs.nixlore.dev> <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666#discussion_r3092658697
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +      SDL2
> +      SDL2_image
> +      libvorbis
> +      fluidsynth
> +      gtk3
> +    ];
> +

The wrapped `buildFHSEnv` output won’t contain the `.desktop` file or icon produced in `unwrapped` (those live under `${unwrapped}/share/...`, not `$out/share/...` of the FHS wrapper). This means installing `rvgl-launcher` likely won’t add a desktop entry/icon. Consider adding `extraInstallCommands` to symlink/copy `share/applications` and the icon(s) from `unwrapped` into the wrapper output (similar to how `pkgs/by-name/lu/lutris/package.nix` does it).
```suggestion

  extraInstallCommands = ''
    mkdir -p $out/share/applications $out/share/pixmaps
    ln -s ${unwrapped}/share/applications/rvgl-launcher.desktop $out/share/applications/rvgl-launcher.desktop
    ln -s ${unwrapped}/share/pixmaps/rvgl-launcher.png $out/share/pixmaps/rvgl-launcher.png
  '';
```
