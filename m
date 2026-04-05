From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 13:51:58 +0000
Message-ID: <501635.rc3036890015@nixpkgs.nixlore.dev>
In-Reply-To: <501635.patch.62663ffaf9ea@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.patch.62663ffaf9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036890015
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -158,13 +158,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    postFixup = ''
> +    makeWrapperArgs="$makeWrapperArgs ''${qtWrapperArgs[*]}"
>      wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
> +
> +    cat > $out/bin/pince << 'EOF'
> +    #!/usr/bin/env bash
> +    if [ "$(id -u)" = "0" ]; then
> +      echo "Please do not run PINCE as root!";

I understand this is present in upstream PINCE.sh but I don't think it should be here. If root is running the script we should just launch pince directly.
