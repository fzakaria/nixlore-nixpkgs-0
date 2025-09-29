From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] {libuecc,ecdsautils,lensfun,sqlitebrowser}: fix build with cmake 4
Date: Mon, 29 Sep 2025 09:29:33 +0000
Message-ID: <447115.rc2387298711@nixpkgs.nixlore.dev>
In-Reply-To: <447115.patch.9a19283b0f9f@nixpkgs.nixlore.dev>
References: <447115@nixpkgs.nixlore.dev> <447115.patch.9a19283b0f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447115#discussion_r2387298711
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuecc/package.nix b/pkgs/by-name/li/libuecc/package.nix
> @@ -15,8 +16,20 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-3h+LC5JlSXNiJlEQxSQzC7+5s+nMp+ll2NQQC5HzTf0=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Don't need both, right?
