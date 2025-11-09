From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 16:59:26 +0000
Message-ID: <459340.rc2508177770@nixpkgs.nixlore.dev>
In-Reply-To: <459340.patch.11e6cfbb33a8@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.patch.11e6cfbb33a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508177770
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -21,13 +21,13 @@
> [...]
> +  version = "0-unstable-2025-10-24";
>  
>    # required for third_party directory creation
>    src = fetchFromGitHub {
>      owner = "ycm-core";
>      repo = "ycmd";
> -    rev = "9160b4eee67ea61c8501bad36d061bcec5340021";
> +    rev = "7895484ad55e0cbd0686e882891d59661f183476";

This was already an issue before the version bump, but `pybind11` is a header library that's vendored with the source. The version that's packaged with nixpkgs shouldn't be listed in `buildInputs`.
