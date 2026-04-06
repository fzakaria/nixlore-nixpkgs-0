From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] audio-share: new module and package init a v0.3.4
Date: Mon, 06 Apr 2026 08:14:22 +0000
Message-ID: <506760.rc3038529797@nixpkgs.nixlore.dev>
In-Reply-To: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev> <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760#discussion_r3038529797
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/as-cmd $out/bin/audio-share
> +    chmod +x $out/bin/audio-share
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    cp bin/as-cmd $out/bin/audio-share
    chmod +x $out/bin/audio-share
    
    runHook postInstall
  '';
```
each phase has pre and post hooks, so that if someone needs to modify the data before or after a phase, they can. When you manually define a phase, remember to add the pre and post hooks back!
