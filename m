From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 19:21:38 +0000
Message-ID: <507754.rc3183933748@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3183933748
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +      "$out/Applications/Handy.app/Contents/MacOS/handy"
> +  '';
> +
> +  preCheck = ''
> +    cd ${finalAttrs.cargoRoot}
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export DYLD_LIBRARY_PATH="${onnxruntime}/lib''${DYLD_LIBRARY_PATH:+:''${DYLD_LIBRARY_PATH}}"

Sorry I noticed this only now.


```suggestion
    export DYLD_LIBRARY_PATH="${lib.get onnxruntime}/lib''${DYLD_LIBRARY_PATH:+:''${DYLD_LIBRARY_PATH}}"
```
