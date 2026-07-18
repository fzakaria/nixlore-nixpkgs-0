From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 21:14:05 +0000
Message-ID: <543252.rc3609205382@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3609205382
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +          wayfreeze
> +          satty
> +          gpu-screen-recorder
> +          ffmpeg
> +          quickshell
> +        ]
> +      }
> +    runHook postInstall

```suggestion
    runHook postInstall
  '';
  
  postInstall = ''
    wrapProgram "$out/bin/msnap" \
      --prefix PATH : ${
        lib.makeBinPath [
          grim
          slurp
          wl-clipboard
          libnotify
          wayfreeze
          satty
          gpu-screen-recorder
          ffmpeg
          quickshell
        ]
      }
```
Wrapping is usually done in `postInstall`.  Philosophically, you can think about it as "once we install the package the way it's meant to be installed, we now *nixify* it with `postInstall`.
