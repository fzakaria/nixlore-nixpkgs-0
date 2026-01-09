From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Fri, 09 Jan 2026 17:28:28 +0000
Message-ID: <446807.rc2677021750@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2677021750
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitti3/package.nix b/pkgs/by-name/ki/kitti3/package.nix
> @@ -1,13 +1,13 @@
> [...]
>    i3ipc,
>    lib,
>    poetry-core,
>    writeScript,
>  }:
>  
> -buildPythonApplication rec {
> +python3Packages.buildPythonApplication {

CI fails as `src` is undefined below in the update script, can you use `finalAttrs.src` there?
```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
