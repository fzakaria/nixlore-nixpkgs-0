From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 13 Dec 2025 23:25:52 +0000
Message-ID: <461805.rc2616591371@nixpkgs.nixlore.dev>
In-Reply-To: <461805.rc2616555763@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev> <461805.rc2616555763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#discussion_r2616591371
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -29,14 +30,16 @@
> [...]
>      owner = "ZL-Audio";
>      repo = "ZLEqualizer";
>      tag = "${finalAttrs.version}";
> -    hash = "sha256-9TmvjBXTrvR0+qnGDFhCczanxiry3d43QVn/pJLUREY=";
> +    hash = "sha256-c5Xg1rfe3Sgul+6dlg+G8QDAFk5t/Wq8tq7uweGsXEk=";
>      fetchSubmodules = true;
> +    # We need the .git to get the commit hash in the settings screen
> +    leaveDotGit = true;

Looking at https://github.com/ZL-Audio/ZLEqualizer/blob/main/cmake-includes/GitVersion.cmake

What if we just ignore all this Git stuff and define `FOOBAR_VERSION` and `FOOBAR_HASH` as CMake flags? Or remove this file and add the two C defines ourselves?
