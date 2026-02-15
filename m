From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osmium-tool:_1.18.0_=E2=86=92_1.19.0?=
Date: Sun, 15 Feb 2026 18:09:33 +0000
Message-ID: <490764.rc2809776244@nixpkgs.nixlore.dev>
In-Reply-To: <490764.rc2809770132@nixpkgs.nixlore.dev>
References: <490764@nixpkgs.nixlore.dev> <490764.rc2809770132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490764#discussion_r2809776244
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  preCheck = ''
> +    export OSMIUM_PAGER=cat
> +  '';

Some tests fail without it:
```
osmium-tool> 300/375 Test #287: show-xml ...........................................***Failed    0.18 sec
osmium-tool> Executing: /build/source/build/src/osmium show -f xml show/input.osm
osmium-tool> CMake Error at /build/source/cmake/run_test_compare_output.cmake:47 (message):
osmium-tool>   Command tested wrote to stderr: Could not run pager: execlp() call failed:
osmium-tool>   No such file or directory
```
