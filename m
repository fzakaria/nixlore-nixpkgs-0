From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 4.2 -> 4.3
Date: Sun, 30 Aug 2026 16:22:48 +0000
Message-ID: <557973.rc3889889174@nixpkgs.nixlore.dev>
In-Reply-To: <557973.patch.ebfb44ab79ed@nixpkgs.nixlore.dev>
References: <557973@nixpkgs.nixlore.dev> <557973.patch.ebfb44ab79ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557973#discussion_r3889889174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
> @@ -36,41 +34,34 @@ in
> [...]
> -      --replace-fail "0.0" "${finalAttrs.version}"
> -  ''
>    # There is broken and complicated logic when setting X265_LATEST_TAG for
>    # mingwW64 builds. This bypasses the logic by setting it at the end of the
>    # file
> -  + lib.optionalString stdenv.hostPlatform.isMinGW ''
> +  postPatch = lib.optionalString stdenv.hostPlatform.isMinGW ''
>      echo 'set(X265_LATEST_TAG "${finalAttrs.version}")' >> ./cmake/Version.cmake

oh like this probably
