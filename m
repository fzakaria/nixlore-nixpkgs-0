From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:46 +0000
Message-ID: <463497.rc2712683040@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683040
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +      substituteInPlace tools/cmake/modules/Findre2.cmake \
> +        --replace-fail "GIT_REPOSITORY https://github.com/google/re2.git" "URL file://${re2-src}" \
> +        --replace-fail "GIT_TAG 2021-02-02" "URL_HASH SHA256=413cb0a900a4c8616975bb4306f530cfd6c65f16c9b3faa814a17acd80195264" \
> +        --replace-fail "GIT_SHALLOW TRUE" "LICENSE_FILE \"LICENSE\"" \
> +        --replace-fail "GIT_PROGRESS TRUE" "LICENSE_URL \"file://${re2-src}/LICENSE\""
> +
> +      # ugly way to force the correct protoc
> +      sed -i '22i\ \ \ set(Protobuf_PROTOC_EXECUTABLE "${buildPackages.protobuf}/bin/protoc")' profiling/proto/CMakeLists.txt

The comment describes this as an "ugly way" to force the correct protoc. While this works, consider if there's a cleaner approach using CMake variables or arguments. If this is a known workaround, it would be helpful to add a comment explaining why this approach is necessary.
