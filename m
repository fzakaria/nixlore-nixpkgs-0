From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Thu, 12 Feb 2026 21:04:21 +0000
Message-ID: <489519.rc2801054855@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2795541852@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2795541852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2801054855
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

I know, since we like hermetic systems, we all would like `bazel` to be more hermetic, but currently it isn't, so this is why we need these dependencies.

I am actively working towards `bazel` being more hermetic that expects the minimum from the host system (e.g. I will make a way to have the bazel CI  also provide a nix platform, and am talking with a bunch of maintainers to get their `rules_*` more compliant).
So hopefully in the future, we can reduce the minium dependencies.

But as of today, bazel and many rules_* as well as projects are not there yet, and until then, we have to provide the dependencies that are commonly needed. There are more projects using bazel 8 now, but currently as a user,  bazel_8 on Nix is not useful due to the removal of bash and python3.
