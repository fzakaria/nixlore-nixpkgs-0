From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Sun, 31 Aug 2025 20:44:33 +0000
Message-ID: <437949.rc2312621167@nixpkgs.nixlore.dev>
In-Reply-To: <437949.rc2312564694@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.rc2312564694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2312621167
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  #~ fontconfig
> +  #~ ]
> +  #~ }
> +  #~ '';
> +
> +  # other fix for runtime panick
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" \

actually this causes runtime problems again:

```
$ ./result/bin/raccoin ~/Portfolio.json 
./result/bin/raccoin: error while loading shared libraries: libssl.so.3: cannot open shared object file: No such file or directory
```

but maybe it is enough to add openssl as well. but it may be another one missing, even after the application started although I clicked through everything I can.
