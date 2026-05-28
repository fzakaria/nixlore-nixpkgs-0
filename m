From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Thu, 28 May 2026 15:42:59 +0000
Message-ID: <525227.rc3318981280@nixpkgs.nixlore.dev>
In-Reply-To: <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3318981280
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +    "-DDEBUG_MODE=OFF"
> +    "-DDISABLED_DEBUG_STUFF=OFF"
> +  ];
> +
> +  postPatch = ''

1. upping Cmake minimum version is more desirable with patching the manifest instead (see #499315 as an example)
2. those debug flags are already off by default, no need to specify that: https://github.com/acmepjz/meandmyshadow/blob/28392b7a770c12e3ac1dd6cdfc85b0a66b6a300b/CMakeLists.txt#L12-L13
```suggestion
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "CMake_Minimum_Required (VERSION 3.1)" "CMake_Minimum_Required (VERSION 3.10)"
```
