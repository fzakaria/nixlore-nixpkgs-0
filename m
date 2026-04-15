From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 22:01:29 +0000
Message-ID: <510357.rc3089632238@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3089632238
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1701,12 +1701,12 @@ final: prev: {
> [...]
> +    version = "0-unstable-2026-04-09";
>      src = fetchFromGitHub {
>        owner = "erooke";
>        repo = "blink-cmp-latex";
> -      rev = "3a958361e275bb5996e8393e7b2595b2f40c15ca";
> -      hash = "sha256-uL3yKHIE2VgQUYZIKl4PFOrccluywSI3ofhZaiUN5rg=";
> +      rev = "4f2910b98dabed17a1667ab806354faa8763098e";
> +      hash = "sha256-MlYg90l1UXNguQpCyfRVSi0hof+/jKAdoX/UnN/ZGwg=";

getting a neovim require check failure on this plugin.

```
E5108: Lua: ...latex-0-unstable-2026-04-09/lua/blink-cmp-latex/init.lua:1: module 'blink.cmp.lib.async' not found:
┃        > 	no field package.preload['blink.cmp.lib.async']
┃        > 	no file './blink/cmp/lib/async.lua'
┃        > 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/luajit-2.1/blink/cmp/lib/async.lua'
┃        > 	no file '/usr/local/share/lua/5.1/blink/cmp/lib/async.lua'
┃        > 	no file '/usr/local/share/lua/5.1/blink/cmp/lib/async/init.lua'
┃        > 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/lua/5.1/blink/cmp/lib/async.lua'
┃        > 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/lua/5.1/blink/cmp/lib/async/init.lua'
┃        > 	no file './blink/cmp/lib/async.so'
┃        > 	no file '/usr/local/lib/lua/5.1/blink/cmp/lib/async.so'
┃        > 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/lib/lua/5.1/blink/cmp/lib/async.so'
┃        > 	no file '/usr/local/lib/lua/5.1/loadall.so'
┃        > 	no file './blink.so'
┃        > 	no file '/usr/local/lib/lua/5.1/blink.so'
┃        > 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/lib/lua/5.1/blink.so'
┃        > 	no file '/usr/local/lib/lua/5.1/loadall.so'
┃        > stack traceback:
┃        > 	[C]: in function
┃        For full logs, run:
┃          nix log /nix/store/gfng2xpx7xwhvscj7n8i1bi351dfpn3z-vimplugin-blink-cmp-latex-0-unstable-2026-04-09.drv

```
