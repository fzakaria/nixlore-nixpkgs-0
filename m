From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Wed, 11 Mar 2026 16:52:00 +0000
Message-ID: <498631.rc2919674530@nixpkgs.nixlore.dev>
In-Reply-To: <498631.rc2915406526@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev> <498631.rc2915406526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#discussion_r2919674530
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -3,16 +3,22 @@
>    stdenv,
>    fetchFromGitHub,
>    fetchpatch,
> -  cmake,
> +  avahi,
> +  avahiSupport ? false,

> Any reason we're defaulting this to false?

service discovery doesnt seem like its core to direwolf's functionality.

>  We're keeping gpsdSupport to false by default because it brings in GTK, which is large

Ive noticed this too. Id like to talk to the maintainers for gpsd and ask them why we default to pulling in those deps for `xgps` and `xgpsspeed`
