From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Wed, 11 Feb 2026 21:21:04 +0000
Message-ID: <489519.rc2795587864@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2795541852@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2795541852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2795587864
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

`rules_python` uses the system python3 to bootstrap calling the python interpreter of `py_binary()`. So that makes calls to `py_binary()` outputs fail without a system Python.

Independent of that, like the other coreutils many projects assume python3 as a standard component available on the system. So without this, a lot of projects are excluded, thus putting it in the minimal environment is needed.
