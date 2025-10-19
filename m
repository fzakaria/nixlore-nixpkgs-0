From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 07:14:06 +0000
Message-ID: <452435.rc2442798758@nixpkgs.nixlore.dev>
In-Reply-To: <452435.patch.07f6c622888e@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev> <452435.patch.07f6c622888e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#discussion_r2442798758
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qjson/default.nix b/pkgs/development/libraries/qjson/default.nix
> @@ -17,6 +17,19 @@ stdenv.mkDerivation rec {
>      sha256 = "1f4wnxzx0qdmxzc7hqk28m0sva7z9p9xmxm6aifvjlp0ha6pmfxs";
>    };
>  
> +  # CMake 2.8.8 is deprecated and no longer supported by CMake > 4

I am surprised this even still builds... Upstream claims build failures e.g. in https://github.com/flavio/qjson/commit/1105e53c0874c556cd9f37cfe04cc2fa798a691e...

That said, upstream does not have a fix for cmake 4 yet, so a substitute seems to make sense.
