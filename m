From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 01:55:33 +0000
Message-ID: <432526.rc2328439294@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328439294
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ''
> +  + lib.optionalString withPython ''
> +    # Remove vendored pybind11
> +    rm -rf src/python_pybind11
> +    substituteInPlace src/CMakeLists.txt --replace-fail \
> +      "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
> +  ''
> +  + lib.optionalString (!withPython) ''

I feel like the correct move is to submit a patch upstream that fixes the CMakeLists in the absence of python and then pull the patch and add it to patches. This all seems really fragile. 

Separately, `substituteInPlace` is the better option than `sed` so that `--replace-fail` can be used to make failed substitutions error.
