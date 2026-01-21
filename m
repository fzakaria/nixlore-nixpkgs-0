From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 12:55:10 +0000
Message-ID: <477789.rc2712457449@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2712457449
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,54 +94,61 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    $out/bin/openroad -version
> -    $out/bin/sta -version
> -
> -    runHook postInstallCheck
> -  '';
> +  versionCheckProgram = "${placeholder "out"}/bin/openroad";
> +  versionCheckProgramArg = [ "-version" ];

```suggestion
  versionCheckProgramArg = "-version";
```
