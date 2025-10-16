From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: add char8_t patch
Date: Thu, 16 Oct 2025 22:08:51 +0000
Message-ID: <450853.rc2437580292@nixpkgs.nixlore.dev>
In-Reply-To: <450853.rc2437571491@nixpkgs.nixlore.dev>
References: <450853@nixpkgs.nixlore.dev> <450853.rc2437571491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450853#discussion_r2437580292
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/nlohmann/json/pull/4736
> +    (fetchpatch {
> +      name = "fix-char8_t.patch";
> +      url = "https://github.com/nlohmann/json/commit/756ca22ec5b0d89b5d107b4c30891d1293650c87.patch?full_index=1";
> +      hash = "sha256-OK8FIXClj5paZNiEvPwJWr5PxyVYtJ3zkRlcZoe8d20=";
> +    })
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isMusl [

Unsure on that part. I just moved it down from the [previous commit](https://github.com/NixOS/nixpkgs/commit/74b7349bd3c8ee59488ff356a3229784f501f4dd). Should it be done another way?
