From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Mon, 25 Aug 2025 15:51:47 +0000
Message-ID: <436597.rc2298477080@nixpkgs.nixlore.dev>
In-Reply-To: <436597.rc2298460479@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.rc2298460479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2298477080
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  '';
> +
> +  # w/o yarn it just generated cryptic errors ENOENT
> +  #
> +  # There are some builds at runtime (marked as "hack" in the src),
> +  # hence we need node_modules set
> +  postInstall = ''
> +    wrapProgram $out/bin/log4brains \

If it doesn't then there is a different diff you should apply.
```suggestion
  preInstall = ''
    mkdir -p $out/lib
    cp -aLrt $out/lib ../../node_modules

    # will get installed by the installPhase, so avoid conflicts
    rm -r $out/lib/node_modules/log4brains
  '';

  installPhase = ''
    # the desired final package is inside of a subdir; switch there
    pushd packages/global-cli

    # pre/postinstall hooks are part of yarnInstallHook
    runHook yarnInstallHook

    popd
  '';

  # w/o yarn it just generated cryptic errors ENOENT
  #
  # There are some builds at runtime (marked as "hack" in the src),
  # hence we need node_modules set
  postInstall = ''
    wrapProgram $out/bin/log4brains \
```
