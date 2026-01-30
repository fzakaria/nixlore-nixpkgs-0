From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Fri, 30 Jan 2026 15:37:59 +0000
Message-ID: <484635.rc2746845169@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2737814360@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2737814360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2746845169
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -444,6 +444,12 @@ in
>      '';
>    };
>  
> +  lua-resty-hmac-ffi = prev.lua-resty-hmac-ffi.overrideAttrs {
> +    postConfigure = ''
> +      rockspecFilename=rockspec/''${rockspecFilename}

I got it to work, but the command fails to format with
```console
λ ./result/bin/luarocks-packages-updater update lua-resty-hmac-ffi
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:jkeys089/lua-resty-hmac/0.06-1
updated pkgs/development/lua-modules/generated-packages.nix
error: experimental Nix feature 'nix-command' is disabled; add '--extra-experimental-features nix-command' to enable it
Traceback (most recent call last):
<--- snip --->
subprocess.CalledProcessError: Command '['nix', 'fmt', PosixPath('pkgs/development/lua-modules/generated-packages.nix')]' returned non-zero exit status 1.
```
I'll figure this out after a while; just putting in an update.
