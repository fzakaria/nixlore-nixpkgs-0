From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: use availability check for systemd
Date: Sun, 20 Jul 2025 11:55:10 +0000
Message-ID: <426101.rc2217780692@nixpkgs.nixlore.dev>
In-Reply-To: <426101.rc2217691458@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev> <426101.rc2217691458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101#discussion_r2217780692
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
> @@ -12,6 +12,7 @@
>    gst_all_1,
>    libvorbis,
>    libcap,
> +  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,

I guess I should have phrased that differently
I agree with the change to `meta.availableOn`, but I wonder why you want to make it overrideable as well. I assumed it is meant as a means to reduce closure size when that is important, but maybe you have a different reason.

To me those knobs look like an invitation to add more store paths for no reason. As soon as this override is used anywhere in `nixpkgs` it would have to be built by Hydra and take up cache space.
