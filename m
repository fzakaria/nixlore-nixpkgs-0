From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 19:23:44 +0000
Message-ID: <507754.rc3183945329@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3183945329
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +      --set WEBKIT_DISABLE_DMABUF_RENDERER 1
> +      --set ALSA_PLUGIN_DIR "${
> +        symlinkJoin {
> +          name = "combined-alsa-plugins";
> +          paths = [
> +            "${pipewire}/lib/alsa-lib"
> +            "${alsa-plugins}/lib/alsa-lib"
> +          ];

Again sorry I noticed these issues only now. Please use `lib.makeSearchPathOutput` here.
