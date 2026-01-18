From: "aguirre-matteo" <aguirre-matteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins: init
Date: Sun, 18 Jan 2026 17:30:08 +0000
Message-ID: <481145.rc2702588370@nixpkgs.nixlore.dev>
In-Reply-To: <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
References: <481145@nixpkgs.nixlore.dev> <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481145#discussion_r2702588370
X-GitHub-Login: aguirre-matteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre-plugins/default.nix b/pkgs/applications/misc/calibre-plugins/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      src = fetchzip {
> +        inherit (plugin.src) name url hash;
> +        stripRoot = false;
> +      };
> +
> +      buildPhase = ''
> +        cp -r $src $out
> +      '';

If I remember correctly, the Home-Manager module expects the zip files at `$out/${plugin-name}.zip`.
