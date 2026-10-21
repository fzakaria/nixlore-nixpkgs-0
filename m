From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Wed, 21 Oct 2026 04:15:40 +0000
Message-ID: <501860.rc4332974875@nixpkgs.nixlore.dev>
In-Reply-To: <501860.patch.94dee1b1843b@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev> <501860.patch.94dee1b1843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#discussion_r4332974875
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/driftwm/package.nix b/pkgs/by-name/dr/driftwm/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  # Tests dlopen libwayland-client before autoPatchelfHook runs
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ wayland ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
> +  '';
> +
> +  # Mirror the install target of upstream's Makefile
> +  postInstall = ''

why not just `make install` instead of copy and pasting
