From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 18:20:29 +0000
Message-ID: <560590.rc3944852743@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944809794@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944809794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944852743
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
> @@ -2,38 +2,22 @@
> [...]
> +  version = "0.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "jbeder";
>      repo = "yaml-cpp";
> -    rev = finalAttrs.version;
> -    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
> +    rev = "yaml-cpp-${finalAttrs.version}";

switched to `tag` and `cmakeBool` for `YAML_CPP_BUILD_TOOLS`.

i also removed `INSTALL_GTEST` since cmake reports it as part of "Manually-specified variables were not used by the project:". it doesn't seem to be affecting the output; i see no files or references to gtest or googletest in the output. it seems to be forced-off by upstream anyway, if i'm reading this correctly: https://github.com/jbeder/yaml-cpp/blob/e5fe9f2cddbd1a9a8b423bbe40cca661aec6208a/test/CMakeLists.txt#L5
