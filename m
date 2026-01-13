From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Tue, 13 Jan 2026 22:55:51 +0000
Message-ID: <479415.rc2688384223@nixpkgs.nixlore.dev>
In-Reply-To: <479415.patch.8b085e094cb2@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev> <479415.patch.8b085e094cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2688384223
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
> @@ -11,12 +11,11 @@
>    perl,
>    ctestCheckHook,
>    enablePython ? false,
> -  pythonPackages,
> +  pythonPackages ? null,

This should be `python3Packages`, the current one points to python2's packages. Lack of rebuild was due to python support being off by default.
