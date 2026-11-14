From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0; navidromePlugins.build*: run tests
Date: Sat, 14 Nov 2026 22:29:50 +0000
Message-ID: <586076.rc4575934249@nixpkgs.nixlore.dev>
In-Reply-To: <586076.patch.d5e9e6dcedf9@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev> <586076.patch.d5e9e6dcedf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076#discussion_r4575934249
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
> @@ -11,6 +12,7 @@ lib.extendMkDerivation {
>    constructDrv = buildGoModule;
>  
>    excludeDrvArgNames = [
> +    "doNativeCheck"

My suggestion is to just have it do it off of `doCheck` so people don't need to learn a new thing.
```suggestion
    "doCheck"
```
Since the "real" checkPhase will never run as these are always cross-compiled.
