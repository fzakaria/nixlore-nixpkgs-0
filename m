From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limboole: init at 1.2
Date: Mon, 19 Oct 2026 17:59:49 +0000
Message-ID: <576007.rc4317096753@nixpkgs.nixlore.dev>
In-Reply-To: <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev> <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007#discussion_r4317096753
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace configure.sh \
> +      --replace-fail 'CC=gcc' 'CC=''$CC'
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure.sh --picosat --lingeling
> +  '';


This is less than ideal.  Messing with directories that aren't the build directory is bad for reproducibility and for build sandboxing.
```suggestion
  postPatch = ''
    tail -n +6 makefile.in > makefile
  '';

  dontConfigure = true;
  
  preBuild = ''
    export CFLAGS="-O3 -DNDEBUG -DVERSION=${finalAttrs.version} -DLIMBOOL_USE_LINGELINE -DLIMBOOLE_USE_PICOSAT -I${picosat}/include/picosat -Wall"
    export LIBS="-llgl -lpicosat"
  '';

```
I think this might work better because it does the same thing as the configure script (setting variables and creating the makefile) without any of the symlinking.
