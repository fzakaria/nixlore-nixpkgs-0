From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_w3m:_0.5.3+git20230121_=E2=86=92_0.5.4;_add_toa?= =?utf-8?q?stal_to_maintainers?=
Date: Sun, 03 Aug 2025 11:21:53 +0000
Message-ID: <430585.rc2249933241@nixpkgs.nixlore.dev>
In-Reply-To: <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
References: <430585@nixpkgs.nixlore.dev> <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430585#discussion_r2249933241
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
> @@ -40,13 +40,13 @@ let
> [...]
> +    owner = "~rkta";
>      repo = "w3m";
>      rev = "v${version}";
> -    hash = "sha256-upb5lWqhC1jRegzTncIz5e21v4Pw912FyVn217HucFs=";
> +    hash = "sha256-A11vHFiyotFncqWRiljRJbHO1wEzmWTEh1DOel803q4=";
>    };
>  
>    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isSunOS "-lsocket -lnsl";

I think we can move the environment variables to `env`

```suggestion
  env = {
    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isSunOS "-lsocket -lnsl";
    
    # we must set these so that the generated files (e.g. w3mhelp.cgi) contain the correct paths.
    PERL = "${perl}/bin/perl";
    MAN = "${man}/bin/man";
    
    # for w3mimgdisplay
    # see: https://bbs.archlinux.org/viewtopic.php?id=196093
    LIBS = lib.optionalString x11Support "-lX11";
  };
```
