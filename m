From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: support `__structuredAttrs`
Date: Sat, 02 May 2026 02:27:40 +0000
Message-ID: <510526.rc3175917406@nixpkgs.nixlore.dev>
In-Reply-To: <510526.rc3175749496@nixpkgs.nixlore.dev>
References: <510526@nixpkgs.nixlore.dev> <510526.rc3175749496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510526#discussion_r3175917406
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -557,7 +557,10 @@ rec {
>          paths = mapPaths (path: "${path}${stripPrefix}") paths;
>          buildCommand = ''
>            mkdir -p $out
> -          for i in $(cat $pathsPath); do
> +          [ -n "$__structuredAttrs" ] || {

Went with
```sh
if [ -n "''${pathsPath:-}" ] && [ -f "$pathsPath" ]; then
  mapfile -d " " -t paths < "$pathsPath"
fi
```
