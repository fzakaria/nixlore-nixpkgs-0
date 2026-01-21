From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:47 +0000
Message-ID: <463497.rc2712683106@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683106
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +
> +  pthreadpool-modded = runCommand "pthreadpool-modded" { } ''
> +    mkdir -p $out
> +    cp -r '${pthreadpool-src}/.' $out/
> +
> +    substituteInPlace $out/cmake/DownloadFXdiv.cmake \
> +      --replace-fail "GIT_REPOSITORY https://github.com/Maratyszcza/FXdiv.git" "URL file://${fxdiv-src}" \
> +      --replace-fail "GIT_TAG master" "URL_HASH SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f"

The same hash value `SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f` is being used as a replacement for multiple different sources (fxdiv, googletest, googlebenchmark, and kleidiai). Each source should have its correct hash value calculated from the fetched source. Using the same hash for different sources will cause build failures when CMake verifies the integrity of downloaded files.
```suggestion
      --replace-fail "GIT_TAG master" ""
```
