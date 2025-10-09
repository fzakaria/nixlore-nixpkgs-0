From: "wadsaek" <wadsaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 11:37:56 +0000
Message-ID: <449951.rc2416495709@nixpkgs.nixlore.dev>
In-Reply-To: <449951.rc2415450594@nixpkgs.nixlore.dev>
References: <449951@nixpkgs.nixlore.dev> <449951.rc2415450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449951#discussion_r2416495709
X-GitHub-Login: wadsaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
> @@ -52,6 +52,9 @@ let
>        "-DCORECLR_DIR=${coreclr-src}/src/coreclr"
>        "-DDOTNET_DIR=${dotnet-sdk}/share/dotnet"
>        "-DBUILD_MANAGED=0"
> +      # CMake 4 dropped support of versions lower than 3.5,
> +      # versions lower than 3.10 are deprecated.
> +      "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"

i was doing such a pr when i noticed this one. maybe i can upload it?
