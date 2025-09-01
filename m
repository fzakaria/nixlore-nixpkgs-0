From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 15:46:48 +0000
Message-ID: <439229.rc2314262236@nixpkgs.nixlore.dev>
In-Reply-To: <439229.rc2314260465@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.rc2314260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314262236
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
> @@ -57,43 +55,28 @@ in
>  
>  stdenv.mkDerivation {
>    pname = "perf-linux";
> -  inherit (kernel) version src;
> +  inherit (linuxHeaders) version src;

I don't think kernel updates should be rebuilding userspace tools — they cause enough rebuilds as it is.  linuxHeaders is our Linux userspace package, and we already use it as the base for e.g. bpftools.
