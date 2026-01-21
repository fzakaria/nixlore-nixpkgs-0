From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:48 +0000
Message-ID: <463497.rc2712683188@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683188
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +        --replace-fail "GIT_REPOSITORY https://github.com/google/googletest.git" "URL file://${googletest-src}" \
> +        --replace-fail "GIT_TAG release-1.12.1" "URL_HASH SHA256=413cb0a900a4c8616975bb4306f530cfd6c65f16c9b3faa814a17acd80195264" \
> +        --replace-fail "GIT_SHALLOW TRUE" "LICENSE_FILE \"LICENSE\"" \
> +        --replace-fail "GIT_PROGRESS TRUE" "LICENSE_URL \"file://${googletest-src}/LICENSE\""
> +
> +      substituteInPlace tools/cmake/modules/Findgoogle_benchmark.cmake \
> +        --replace-fail "GIT_REPOSITORY https://github.com/google/benchmark.git" "URL file://${googlebenchmark-src}" \
> +        --replace-fail "GIT_TAG v1.7.0" "URL_HASH SHA256=413cb0a900a4c8616975bb4306f530cfd6c65f16c9b3faa814a17acd80195264" \

The hash value `SHA256=413cb0a900a4c8616975bb4306f530cfd6c65f16c9b3faa814a17acd80195264` is being reused from googletest. This should be the actual hash of the googlebenchmark source.
```suggestion
        --replace-fail "GIT_TAG v1.7.0" "URL_HASH SHA256=063fd18c4d8c0e938789a3d0689be898c758b66e16638fe3744d2f56a393d015" \
```
