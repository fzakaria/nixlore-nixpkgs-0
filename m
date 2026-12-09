From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: add python3 to PATH for agent integration hooks
Date: Wed, 09 Dec 2026 16:32:48 +0000
Message-ID: <599873.rc4859975106@nixpkgs.nixlore.dev>
In-Reply-To: <599873.patch.096da29b596d@nixpkgs.nixlore.dev>
References: <599873@nixpkgs.nixlore.dev> <599873.patch.096da29b596d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599873#discussion_r4859975106
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -95,6 +99,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        install -d "$out/share/herdr"
>        cp -r src/integration/assets "$out/share/herdr/integrations"
>        find "$out/share/herdr/integrations" -name '*.test.ts' -delete
> +    ''
> +    + lib.optionalString withPython ''
> +      wrapProgram "$out/bin/herdr" --suffix PATH : ${lib.makeBinPath [ python3 ]}

Nit: a short comment here would help, like the `notify-send` one above. Something like:

```suggestion
    # The agent integration hooks silently exit when python3 is not on PATH.
    # They are copied into $HOME by `herdr integration install`, so a store
    # path substituted into them would dangle after an update and GC; wrap instead.
    # https://github.com/herdrdev/herdr/issues/5348
    + lib.optionalString withPython ''
      wrapProgram "$out/bin/herdr" --suffix PATH : ${lib.makeBinPath [ python3 ]}
```
