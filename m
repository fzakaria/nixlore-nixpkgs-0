From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: 4.1a -> 4.1a-unstable-2021-01-02
Date: Mon, 13 Oct 2025 06:35:42 +0000
Message-ID: <450998.rc2425331986@nixpkgs.nixlore.dev>
In-Reply-To: <450998.rc2425264023@nixpkgs.nixlore.dev>
References: <450998@nixpkgs.nixlore.dev> <450998.rc2425264023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450998#discussion_r2425331986
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui/package.nix b/pkgs/by-name/li/libui/package.nix
> @@ -2,69 +2,48 @@
> [...]
> -      --replace-fail "strcasecmp" "g_strcasecmp"
> -  '';
> -
> -  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    sed -i 's/set(CMAKE_OSX_DEPLOYMENT_TARGET "10.8")//' ./CMakeLists.txt
> -  '';
> +  patches = [
> +    ./darwin_versions.patch

Those automatic replies were custom made. For this specific comment, I took inspiration from https://github.com/jtojnar/nixpkgs-hammering/tree/main/explanations.

Regarding `fetchpatch2`, I don't think it should be needed here.
