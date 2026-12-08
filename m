From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arma3-unix-launcher: 420 -> 461, modernize
Date: Tue, 08 Dec 2026 17:07:25 +0000
Message-ID: <599093.rc4844570973@nixpkgs.nixlore.dev>
In-Reply-To: <599093.rc4841720584@nixpkgs.nixlore.dev>
References: <599093@nixpkgs.nixlore.dev> <599093.rc4841720584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599093#discussion_r4844570973
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -1,86 +1,122 @@
> [...]
> +    file(WRITE "''${CMAKE_CURRENT_BINARY_DIR}/empty.cpp" "")
> +    add_library(curlpp_static OBJECT "''${CMAKE_CURRENT_BINARY_DIR}/empty.cpp")
> +    target_link_libraries(curlpp_static INTERFACE curlpp CURL::libcurl)
> +  '';
> +
> +  # The zip uses backslash path separators, which makes `unzip` (and therefore
> +  # fetchzip) bail out. CMake's extractor handles it fine.
> +  steamworksSdk =

I think in theory, yes, it just wouldn't be a drop in replacement because the repo that upstream uses also includes stuff for cmake to recognize it as a package. Switching to the nixpkgs version would break anyone's config that includes this package until they manually downloaded the sdk (since the nix package uses requireFile) as well.
