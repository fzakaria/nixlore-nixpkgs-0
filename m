From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron, aeron-cpp: 1.50.2 -> 1.54.0
Date: Sun, 19 Apr 2026 09:39:33 +0000
Message-ID: <501950.rc3106587690@nixpkgs.nixlore.dev>
In-Reply-To: <501950.patch.32672fe3d120@nixpkgs.nixlore.dev>
References: <501950@nixpkgs.nixlore.dev> <501950.patch.32672fe3d120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501950#discussion_r3106587690
X-GitHub-Login: marcin-serwin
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

Patches are more robust than using sed because they fail once they no longer apply. Is there a strong reason to switch?
