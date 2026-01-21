From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:39:57 +0000
Message-ID: <463497.rc2712623306@nixpkgs.nixlore.dev>
In-Reply-To: <463497.rc2599827443@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.rc2599827443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712623306
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,127 +1,427 @@
> [...]
> +    rev = "2021-02-02";
> +    sha256 = "sha256-jOfcmuFvU7B67UjHZ0MwVHfrsTaN1Pem2uUHYmprZ2I=";
> +  };
> +
> +  custom-flatc = buildPackages.flatbuffers.overrideAttrs {
> +    version = "24.3.25";
> +    src = modded-flatbuffers;
> +  };

at least they are written out - the previous bazel build just did _magic_ and ended with a big, meaningless hash over all sources

but yes, lots of work went into this
