From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Thu, 09 Jul 2026 13:02:39 +0000
Message-ID: <478061.rc3551775082@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3551775082
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -154,14 +167,17 @@ stdenv.mkDerivation rec {
> [...]
> +      "$EXECSTRING" \
>        --output="$(pwd)/Xyce_Test" \
>        --xyce_test="''${TEST_ROOT}" \
>        --taglist="$($TEST_ROOT/TestScripts/suggestXyceTagList.sh "$XYCE_BINARY" | sed -E -e 's/TAGLIST=([^ ]+).*/\1/' -e '2,$d')" \
>        --resultfile="$(pwd)/test_results" \
>        --excludelist="$EXCLUDE_TESTS_FILE" \
> -      "''${EXECSTRING}"
> +      --numproc="''${NIX_BUILD_CORES}"

The product of the testbench runner "--numproc" and MPI's "-np" should not exceed the available number of cores.
