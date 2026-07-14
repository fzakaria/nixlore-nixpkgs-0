From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 21:00:31 +0000
Message-ID: <541934.rc3582589486@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582589486
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # Plain PATH wrap is enough for faust-tester (just calls faust2plot from
> +    # the propagated faust). faustbench and faust2object compile C++ at
> +    # runtime, so they get wrapWithBuildEnv treatment via a separate wrapper
> +    # step below.
> +    wrapProgram $out/bin/faust-tester \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ faust ]}"
> +
> +    # For the two compile-driving scripts, mirror what faust.wrapWithBuildEnv

Would be gret if we can reuse that code, but fine...
