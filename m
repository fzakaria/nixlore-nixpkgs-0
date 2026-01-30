From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: add build options
Date: Fri, 30 Jan 2026 10:27:33 +0000
Message-ID: <485228.rc2745606867@nixpkgs.nixlore.dev>
In-Reply-To: <485228.rc2745323760@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev> <485228.rc2745323760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228#discussion_r2745606867
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -29,6 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/greyboxaudio/SG-323/pull/26.patch";
> +      hash = "sha256-k1KY6elA6sajVLgI2omW9LpMdB5RtKA4NsE/G/b/SdM=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "FORMATS VST3 AAX AU LV2" "FORMATS ${formats}"

As in my other recent PRs, using `lib.cmakeFeature "FORMATS" "..."` in `cmakeFlags` does not have any effect :/
