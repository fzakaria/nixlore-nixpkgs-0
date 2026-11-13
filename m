From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ab-av1: Fix ffmpeg missing from PATH, add maintainer
Date: Fri, 13 Nov 2026 17:21:05 +0000
Message-ID: <553581.rc4566438725@nixpkgs.nixlore.dev>
In-Reply-To: <553581.patch.174257bf708a@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev> <553581.patch.174257bf708a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581#discussion_r4566438725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
> @@ -19,9 +21,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            withSvtav1 = true;
> +            withVmaf = true;
> +            withOpus = true;
> +          })
> +        ]
> +      }
> +
>      installShellCompletion --cmd ab-av1 \

```suggestion
  postInstall = ''
    wrapProgram $out/bin/ab-av1 \
      --prefix PATH : ${
        lib.makeBinPath [
          (ffmpeg-headless.override {
            withSvtav1 = true;
            withVmaf = true;
            withOpus = true;
          })
        ]
      }
  ''
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd ab-av1 \
```

I don't think we are supposed to overwrite the options of ffmpeg-headless. Can we do a separate PR with a commit targeting staging that enables those things? Alternatively we can split this, if that is not strictly required.
