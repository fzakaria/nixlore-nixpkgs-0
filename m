From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nginxModules: upgrade to derivations
Date: Fri, 31 Jul 2026 17:47:12 +0000
Message-ID: <545717.rc3692320164@nixpkgs.nixlore.dev>
In-Reply-To: <545717.patch.7672ed9a5f85@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev> <545717.patch.7672ed9a5f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717#discussion_r3692320164
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
> @@ -18,17 +18,6 @@ mkNginxPlugin (finalAttrs: {
> [...]
> -  # njs module sources have to be writable during nginx build, so we copy them
> -  # to a temporary directory and change the module path in the configureFlags
> -  preConfigure = ''
> -    NJS_SOURCE_DIR=$(readlink -m "$TMPDIR/${finalAttrs.src}")
> -    mkdir -p "$(dirname "$NJS_SOURCE_DIR")"
> -    cp --recursive "${finalAttrs.src}" "$NJS_SOURCE_DIR"
> -    chmod -R u+rwX,go+rX "$NJS_SOURCE_DIR"
> -    export configureFlags="''${configureFlags/"${finalAttrs.src}"/"$NJS_SOURCE_DIR/nginx"} --with-ld-opt='-lz'"

This part also replaces `finalAttrs.src` with `./nginx` in the configure cmdline which is actually important because that's where the `config`-file is in. Right now this gives me

```
./configure: error: no /build/dxwvbxvspx0c4f0hbdadgjkvbpmsi82d-nginx-mod-njs-0.9.4/config was found
```
