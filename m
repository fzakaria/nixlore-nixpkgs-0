From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:48 +0000
Message-ID: <463497.rc2712683147@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683147
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +
> +  xnnpack-modded = runCommand "xnnpack-modded" { } ''
> +    mkdir -p $out
> +    cp -r '${xnnpack-src}/.' $out/
> +
> +    substituteInPlace $out/cmake/DownloadKleidiAI.cmake \
> +      --replace-fail "URL https://github.com/ARM-software/kleidiai/archive/dc69e899945c412a8ce39ccafd25139f743c60b1.zip" "URL file://${kleidiai-modded}" \
> +      --replace-fail "URL_HASH SHA256=439926527fca9405ae90b602a3938d3435751ec78492e5f1c62d85f5df8c2784" "URL_HASH SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f"

The same hash value `SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f` is being used for kleidiai, but this should be the actual hash of the kleidiai-modded source. Each source needs its own correct hash value.
