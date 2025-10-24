From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Fri, 24 Oct 2025 01:05:56 +0000
Message-ID: <454402.rc2458228019@nixpkgs.nixlore.dev>
In-Reply-To: <454402.rc2455989519@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.rc2455989519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2458228019
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
> @@ -18,12 +20,15 @@ let
> [...]
> +  xnu = apple-sdk_15.sourceRelease "xnu"; # Needed for `posix_spawn_secflag_options`
>  
>    privateHeaders = stdenvNoCC.mkDerivation {
>      name = "system_cmds-deps-private-headers";
>  
>      buildCommand = ''
> +      mkdir -p "$out/include/sys"
> +      '${lib.getExe AvailabilityVersions}' ${lib.getVersion apple-sdk} "$out"

> The normal availability headers already provide empty stubs for __SPI_AVAILABLE, __SPI_DEPRECATED, and __SPI_DEPRECATED_WITH_REPLACEMENT, so we can patch out the #include without ill effect

I use AvailabilityVersions because it’s packaged and provides the headers that are needed. Maybe the other source releases should be using it to get working definitions of those macros. I usually patch them out due to certain platforms causing problems. The reason why the other headers are copied from the sources is because we don’t have working derivations for xnu, Libc, etc to provide their private headers. It can be a huge pain in the ass when I have to scrape particular definitions out of the headers (e.g., network_cmds). I would like to restore those packages as part of creating an internal/private SDK to allow building the source releases with as few changes as possible, but that’s a 26.05 or (more likely) 26.11 activity.

(I fixed the `gen-headers` thing.)
