From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arma3-unix-launcher: 420 -> 461, modernize
Date: Tue, 08 Dec 2026 21:42:52 +0000
Message-ID: <599093.rc4848157906@nixpkgs.nixlore.dev>
In-Reply-To: <599093.rc4841720584@nixpkgs.nixlore.dev>
References: <599093@nixpkgs.nixlore.dev> <599093.rc4841720584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599093#discussion_r4848157906
X-GitHub-Login: UlyssesZh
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

Yes there is a tradeoff. Personally I am inclined towards using the library packaged in nixpkgs to reduce the number of trusted sources of binary blobs and to update the library more promptly.

However it is fine if you still want to keep it as currently is. The discussion will then continue in the future. I plan to open multiple PRs for handling how packages consume `libsteam_api`. I currently have an unmature model in mind that can reach a good balance, the details of which is outside the scope of this PR.
