From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-tray-bridge: init at 0.1.0-unstable-2026-02-16
Date: Mon, 16 Mar 2026 00:05:59 +0000
Message-ID: <496570.rc2937578144@nixpkgs.nixlore.dev>
In-Reply-To: <496570.rc2937324053@nixpkgs.nixlore.dev>
References: <496570@nixpkgs.nixlore.dev> <496570.rc2937324053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496570#discussion_r2937578144
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-tray-bridge/package.nix b/pkgs/by-name/wl/wl-tray-bridge/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    cairo
> +    pango
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/wl-tray-bridge \
> +      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ wayland ]}

It makes complete sense in hindsight, but I never thought about the fact that patchelf could be used for this. Thank you for the suggestion :-)
