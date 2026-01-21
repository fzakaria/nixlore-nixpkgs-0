From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:47 +0000
Message-ID: <463497.rc2712683127@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683127
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +
> +  kleidiai-modded = runCommand "kleidiai-modded" { } ''
> +    mkdir -p $out
> +    cp -r '${kleidiai-src}/.' $out/
> +
> +    substituteInPlace $out/cmake/FetchGTest.cmake \
> +      --replace-fail "URL         \''${CMAKE_CURRENT_SOURCE_DIR}/third_party/googletest-v1.14.0.zip" "URL file://${googletest-src}" \
> +      --replace-fail "URL_HASH    SHA256=1f357c27ca988c3f7c6b4bf68a9395005ac6761f034046e9dde0896e3aba00e4" "URL_HASH SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f"

The same hash value `SHA256=2e35f9922bdf1dba82200e6917da94becc06d608ce168dc23295f4551f829f7f` is being used for googletest, but this should be the actual hash of the googletest source. Each source needs its own correct hash value.
