From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: 4.1a -> 4.1a-unstable-2021-01-02
Date: Mon, 13 Oct 2025 06:26:52 +0000
Message-ID: <450998.rc2425319603@nixpkgs.nixlore.dev>
In-Reply-To: <450998.rc2425264023@nixpkgs.nixlore.dev>
References: <450998@nixpkgs.nixlore.dev> <450998.rc2425264023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450998#discussion_r2425319603
X-GitHub-Login: Prince213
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

I wonder where this paragraph come from.  Should be added to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md.  Also next time maybe also add a line saying that for fetchpatch2 also append `?full_index=1` and regenerate hash.
