From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: 4.4.2 -> 5.0.0-beta.4
Date: Tue, 18 Aug 2026 18:48:24 +0000
Message-ID: <549738.rc3806969382@nixpkgs.nixlore.dev>
In-Reply-To: <549738.rc3797175085@nixpkgs.nixlore.dev>
References: <549738@nixpkgs.nixlore.dev> <549738.rc3797175085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738#discussion_r3806969382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -1,142 +1,208 @@
> [...]
> +  # these sources are generated using the generate-deps.py script, needed to set cmake's
> +  # FetchContent source dirs to the expected commits
>  
> -  cryptopp-src = fetchgit {
> -    url = "https://github.com/weidai11/cryptopp.git";
> -    tag = "CRYPTOPP_8_9_0";
> -    hash = "sha256-HV+afSFkiXdy840JbHBTR8lLL0GMwsN3QdwaoQmicpQ=";
> +  bufferstream-src = fetchgit {

Only now realized that you probably meant we should be using `${package-name.src}` for the repos that are already packaged in nixpkgs. In my testing I run into CMake errors doing that with certain sources, because the passed values interfere with commands like `add_subdirectory` or `configure_file` in configure step of needed-vendored sources. But for most of them it doesn't break the build, or *can* be worked around so I can switch them to nixpkgs srcs if I should. It'll make updates have a bit more trial and error but if it's proper practice I'll make the change.
