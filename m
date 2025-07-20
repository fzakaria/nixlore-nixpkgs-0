From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: use availability check for systemd
Date: Sun, 20 Jul 2025 14:24:20 +0000
Message-ID: <426101.rc2217842374@nixpkgs.nixlore.dev>
In-Reply-To: <426101.rc2217691458@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev> <426101.rc2217691458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101#discussion_r2217842374
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
> @@ -12,6 +12,7 @@
>    gst_all_1,
>    libvorbis,
>    libcap,
> +  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,

> As soon as this override is used anywhere in `nixpkgs` it would have to be built by Hydra and take up cache space.

That's true, but in my experience, it's pretty rare for overrides like that to be used in Nixpkgs, so I don't think the risk is very high. People tend to reach for overrides when they need to break a dependency cycle, or solve a compatibility problem with a dependent package that needs some custom configuration for a dependency, neither of which would be the case here.  It's also quite useful to be able to do an override when working on the package to ensure it still builds in the not-available case, even when building for a system where it would be available.  Otherwise, you have to do some digging to figure out which platforms to use to test the non-available case, and then probably do a very expensive cross build.  In any case, given this is by far the most common way to do this across Nixpkgs, it would be quite a change to switch to discouraging it — something to discuss more broadly, rather than on individual PRs just applying the conventional pattern.
