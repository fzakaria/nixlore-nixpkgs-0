From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyoprf: init at 0.7.1
Date: Tue, 12 Aug 2025 02:05:59 +0000
Message-ID: <432855.rc2268401254@nixpkgs.nixlore.dev>
In-Reply-To: <432855.rc2268090281@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev> <432855.rc2268090281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855#discussion_r2268401254
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postPatch =
> +    let
> +      soext = stdenv.hostPlatform.extensions.sharedLibrary;
> +    in
> +    ''
> +      substituteInPlace ./pyoprf/__init__.py --replace-fail \
> +        "ctypes.util.find_library('oprf') or ctypes.util.find_library('liboprf')" "'${liboprf}/lib/liboprf${soext}'"

applied
