From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Wed, 03 Sep 2025 13:11:20 +0000
Message-ID: <432446.rc2318936612@nixpkgs.nixlore.dev>
In-Reply-To: <432446.patch.abf2fec82680@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev> <432446.patch.abf2fec82680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#discussion_r2318936612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
> @@ -24,6 +24,19 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/nix-support
> +    cat > $out/nix-support/setup-hook <<EOF
> +    # Setup-hook to add Intel OpenGL driver libs to LD_LIBRARY_PATH if available
> +    if [ -d /run/opengl-driver/lib ]; then
> +      export LD_LIBRARY_PATH="/run/opengl-driver/lib:$LD_LIBRARY_PATH"
> +    fi
> +    if [ -d /run/opengl-driver-32/lib ]; then
> +      export LD_LIBRARY_PATH="/run/opengl-driver-32/lib:$LD_LIBRARY_PATH"

```suggestion
      export LD_LIBRARY_PATH="/run/opengl-driver-32/lib${LD_LIBRARY_PATH:+:}${LD_LIBRARY_PATH:-}"
```
