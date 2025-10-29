From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 12:27:14 +0000
Message-ID: <456702.rc2472811689@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3393050643@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3393050643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2472811689
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    )
> +  '';
> +
> +  postFixup = ''
> +    # Get the full absolute path
> +    DIST_PATH=$(realpath $out/share/${pname}/dist)
> +
> +    wrapProgram $out/bin/${pname} \

This is causing double-wrapping.
```
$ ls -A result/bin/
deadlock-modmanager  .deadlock-modmanager-wrapped  .deadlock-modmanager-wrapped_
```
Just move all these args into the `gappsWrapperArgs` bit you have above.
