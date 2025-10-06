From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: drop openh264 override; add x11 argument; fix version
Date: Mon, 06 Oct 2025 01:23:08 +0000
Message-ID: <448931.rc2404775404@nixpkgs.nixlore.dev>
In-Reply-To: <448931.patch.5faf70b127ff@nixpkgs.nixlore.dev>
References: <448931@nixpkgs.nixlore.dev> <448931.patch.5faf70b127ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931#discussion_r2404775404
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -18,25 +21,41 @@
>    curl,
>    jq,
>    nix-update,
> +  withX11 ? true,

Should this be `stdenv.hostPlatform.isLinux`? Although it probably doesn't matter much, even just passing the X11 dependencies to an inert `runtimeDependencies` input will necessarily cause them to get evaluated.
