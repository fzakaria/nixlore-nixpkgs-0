From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: unbreak
Date: Fri, 03 Oct 2025 20:06:50 +0000
Message-ID: <436281.rc2403229971@nixpkgs.nixlore.dev>
In-Reply-To: <436281.rc2402583879@nixpkgs.nixlore.dev>
References: <436281@nixpkgs.nixlore.dev> <436281.rc2402583879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436281#discussion_r2403229971
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -4,48 +4,60 @@
> [...]
> +  rapidjson = fetchurl {
> +    url = "https://github.com/miloyip/rapidjson/archive/9bd618f545ab647e2c3bcbf2f1d87423d6edf800.tar.gz";
> +    hash = "sha256-O66yxOidLgLqk5+PAuP67H8eDxnVOK+3BQCQPjrPVxM=";
> +  };
> +  mpack = fetchurl {
> +    url = "https://github.com/ludocode/mpack/archive/df17e83f0fa8571b9cd0d8ccf38144fa90e244d1.tar.gz";
> +    hash = "sha256-hyiXygbAHnNgF4TIg+DemBvtdBnSgJ7fAhknVuL+T/c=";
> +  };

@SuperSandro2000 maybe, but it's not straightforward. It expects those tarballs to exist in a certain location, and tries to fetch them if they don't. I was able to patch that out, but it fails to build, because our version of mpack doesn't copy the header files.

~My attempt is here: https://gist.github.com/deejayem/51e843e46dbcb92982522074c0b5f0e5~

So we can either go with the version on this PR, or we can look at updating mpack to copy the header files, if you think that approach is better.
