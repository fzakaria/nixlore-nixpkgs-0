From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: fix darwin build
Date: Wed, 11 Feb 2026 18:15:40 +0000
Message-ID: <489489.rc2794764288@nixpkgs.nixlore.dev>
In-Reply-To: <489489.patch.1aac50609096@nixpkgs.nixlore.dev>
References: <489489@nixpkgs.nixlore.dev> <489489.patch.1aac50609096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489489#discussion_r2794764288
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -640,12 +637,16 @@ let
> [...]
> +          lib.optionalString (editor && withMono) ''
> +            echo "Generating Glue"
> +            bin/${binary} --headless --generate-mono-glue modules/mono/glue
> +            echo "Building C#/.NET Assemblies"
> +            python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
> +          ''
> +          + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +            scons $sconsFlags generate_bundle=yes

in a non-mono build it can generate the bundle in the main build, but with mono it needs to build the assemblies in between
