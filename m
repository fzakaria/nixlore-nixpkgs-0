From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 13:27:36 +0000
Message-ID: <462560.rc2534075641@nixpkgs.nixlore.dev>
In-Reply-To: <462560.rc2534011129@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.rc2534011129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534075641
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +        lib.makeLibraryPath [
> +          libGL
> +          libvlc
> +        ]
> +      } $out/bin/Ani
> +  '';
> +
> +  ANDROID_SDK_HOME = "$(pwd)";

Because if you do not provide this, Android SDK will try to write metric data in `/var/lib/` at build time, which is apparently not possible on NixOS.
