From: "TomatoCream" <TomatoCream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron, aeron-cpp: 1.50.2 -> 1.54.0
Date: Mon, 09 Nov 2026 13:49:49 +0000
Message-ID: <501950.rc4513434228@nixpkgs.nixlore.dev>
In-Reply-To: <501950.rc3106587690@nixpkgs.nixlore.dev>
References: <501950@nixpkgs.nixlore.dev> <501950.rc3106587690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501950#discussion_r4513434228
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
> @@ -37,16 +37,33 @@ stdenv.mkDerivation {
> [...]
> -  patches = [
> -    ./aeron-all.patch
> -    # Use pre-built aeron-all.jar from Maven repo, avoiding Gradle
> -
> -    ./aeron-archive-sbe.patch
> -    # Use SBE tool to generate C++ codecs, avoiding Gradle
> -  ];
> +  postPatch = ''

No strong reason — patches are the right call. I've reverted the `postPatch`/sed version in the current revision; `aeron-all.patch` and `aeron-archive-sbe.patch` apply cleanly to 1.54.0 (`patch -p1 --dry-run`). The sed version would silently no-op if upstream changed the CMake blocks, which is the failure mode patches avoid.
