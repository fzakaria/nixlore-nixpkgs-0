From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 09:46:52 +0000
Message-ID: <487363.rc2781648178@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2781648178
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -102,24 +104,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      patchShebangs tests ./misc/yosys-config.in
>    '';
>  
> +  postInstall = ''
> +    # Create the symlink that sby and other tools expect
> +    ln -s ${lib.getExe abc-verifier} $out/bin/yosys-abc
> +  '';

```suggestion
  # Create the symlink that sby and other tools expect
  postInstall = ''
    ln -s ${lib.getExe abc-verifier} $out/bin/yosys-abc
  '';
```
