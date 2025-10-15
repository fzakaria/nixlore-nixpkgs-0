From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: force CMake compatibility
Date: Wed, 15 Oct 2025 08:32:48 +0000
Message-ID: <450433.rc2431622092@nixpkgs.nixlore.dev>
In-Reply-To: <450433.rc2431058456@nixpkgs.nixlore.dev>
References: <450433@nixpkgs.nixlore.dev> <450433.rc2431058456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450433#discussion_r2431622092
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentoonz/package.nix b/pkgs/by-name/op/opentoonz/package.nix
> @@ -126,6 +127,17 @@ stdenv.mkDerivation {
>  
>    postUnpack = "sourceRoot=$sourceRoot/toonz";
>  
> +  patches = [
> +    # CMake compatibility hotfix.
> +    # Please remove after opentoonz-ver > 1.7.1.1
> +    (fetchpatch2 {
> +      url = "https://github.com/opentoonz/opentoonz/compare/v1.7.1.1...b56fc841ed94e46fdc5a478e5c135d5404800c9d.patch?full_index=1";

> The upstream moves very fast, therefore, the CMakeLists.txt files are constantly changing

In that case, I would rather just `substituteInPlace` the relevant line in `CMakeLists.txt`.
