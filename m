From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Thu, 12 Feb 2026 22:06:29 +0000
Message-ID: <482877.rc2801287266@nixpkgs.nixlore.dev>
In-Reply-To: <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2801287266
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,264 @@
> [...]
> +        };
> +      };
> +    in
> +    map.${cpuName} or (throw "Unsupported arch: ${cpuName}");
> +
> +  targetArchInfo = getArchInfo stdenv.hostPlatform.parsed.cpu.name;
> +
> +  buildArchInfo = getArchInfo stdenv.buildPlatform.parsed.cpu.name;

```suggestion
  getArchInfo =
    platform:
      let
        arch =
          if platform.isx86_64 then
            "x64"
          else
            platform.linuxArch;
      in
      {
        inherit arch;
        outSuffix = lib.strings.toUpper arch;
      };

  targetArchInfo = getArchInfo stdenv.hostPlatform;

  buildArchInfo = getArchInfo stdenv.buildPlatform;
```

Something like this is probably better.
