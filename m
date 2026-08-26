From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {sysprof,libsysprof-capture}: move to pkgs/by-name
Date: Wed, 26 Aug 2026 21:50:59 +0000
Message-ID: <556824.rc3867007897@nixpkgs.nixlore.dev>
In-Reply-To: <556824.rc3866831547@nixpkgs.nixlore.dev>
References: <556824@nixpkgs.nixlore.dev> <556824.rc3866831547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556824#discussion_r3867007897
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7911,9 +7911,7 @@ with pkgs;
>      kernel = null;
>    }; # sysdig is a client, for a driver look at linuxPackagesFor
>  
> -  sysprof = callPackage ../development/tools/profiling/sysprof { };
> -
> -  libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
> +  libsysprof-capture = callPackage ../by-name/sy/sysprof/capture.nix { };

Yeah, I thought keeping it next to the sysprof derivation would make sense as libsysprof-capture is currently relatively tightly coupled to sysprof. But it was like a 60/40 decision for me, so no strong opinions on this one.
