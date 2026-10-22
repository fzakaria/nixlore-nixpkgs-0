From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: 726 -> 770, modernize
Date: Thu, 22 Oct 2026 08:24:07 +0000
Message-ID: <572787.rc4346103631@nixpkgs.nixlore.dev>
In-Reply-To: <572787.patch.2572f308f30c@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev> <572787.patch.2572f308f30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787#discussion_r4346103631
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
> @@ -3,64 +3,66 @@
> [...]
>    ];
>  
>    # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
>    cmakeFlags = [
> -    (lib.cmakeFeature "REDUMPER_VERSION_BUILD" "${finalAttrs.src.tag}")
> +    (lib.cmakeFeature "REDUMPER_VERSION_BUILD" finalAttrs.src.tag)
>      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
> +    (lib.cmakeFeature "REDUMPER_LINKER_FLAGS" "")

Please put a comment for the reason this is here, like "The default is -static, but we don't want that" or something
