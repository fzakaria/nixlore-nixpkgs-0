From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: unbreak
Date: Sat, 04 Oct 2025 19:45:19 +0000
Message-ID: <436281.rc2404146602@nixpkgs.nixlore.dev>
In-Reply-To: <436281.rc2402583879@nixpkgs.nixlore.dev>
References: <436281@nixpkgs.nixlore.dev> <436281.rc2402583879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436281#discussion_r2404146602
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

mpack in nixpkgs isn't the same mpack being used here (the one in nixpkgs isn't anything to do with msgpack). I did get this working with libb64 and rapidjson from nixpkgs, and mpack from the tarball. So that's another option. Since it's by the same author as msgpack-tools, this mpack library might not be used by anything else, so probably isn't worth adding to nixpkgs. This version works: https://gist.github.com/deejayem/7847d7f5e741ca42ac21a5d46f6dc05c

@SuperSandro2000 what do you think? Should we stick with the approach currently used, which matches more closely what the upstream build does, or should I raise a PR to use libb64 and rapidjson from nixpkgs, as in the gist?
