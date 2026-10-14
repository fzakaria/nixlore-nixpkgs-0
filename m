From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 10:02:52 +0000
Message-ID: <573086.rc4269383286@nixpkgs.nixlore.dev>
In-Reply-To: <573086.rc4266664971@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.rc4266664971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4269383286
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somewm/package.nix b/pkgs/by-name/so/somewm/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +        pango.out
> +      ]
> +      ++ extraGIPackages;
> +      giTypelibPath = lib.makeSearchPath "lib/girepository-1.0" giPackages;
> +      importEnvironment = "${lib.getExe' dbus "dbus-update-activation-environment"} --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=somewm; exec ${lib.getExe' coreutils "cat"} > /dev/null";
> +    in
> +    ''
> +      wrapProgram $out/bin/somewm \

flattened: `dontWrapGApps` plus a single `wrapProgram` that reuses `gappsWrapperArgs`.
