From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.33.0 -> 0.36.1
Date: Fri, 02 Jan 2026 11:20:31 +0000
Message-ID: <452639.rc2657545420@nixpkgs.nixlore.dev>
In-Reply-To: <452639.rc2656780568@nixpkgs.nixlore.dev>
References: <452639@nixpkgs.nixlore.dev> <452639.rc2656780568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452639#discussion_r2657545420
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -14,29 +15,30 @@
> [...]
> +  libxkbcommon,
> +  wayland,
> +  fontconfig,
> +  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  pulseaudioSupport ?
> +    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,

I mostly followed this as this is what SDL had in its own build package, and since its now bundled in replicating what it does seemed the most ideal. The android conditions are definitely a bit overkill here though.
