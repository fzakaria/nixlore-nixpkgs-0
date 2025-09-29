From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 03:59:46 +0000
Message-ID: <447061.rc2386626986@nixpkgs.nixlore.dev>
In-Reply-To: <447061.rc2386608673@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev> <447061.rc2386608673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#discussion_r2386626986
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +  };
> +
> +  postInstall = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${mainProgram} \
> +      --add-flags $out/lib/node_modules/${mainProgram} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"

Right it should be `OscGoesBrrr`, same for `mainProgram`, my bad!
My suggestion was about making it fixed 😅
