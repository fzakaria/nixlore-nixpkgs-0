From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 14:59:16 +0000
Message-ID: <501635.rc3036960962@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036890015@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036890015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036960962
X-GitHub-Login: yuannan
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

you are not supposed to do that anyway, if you just run pince now and you have pkexec or sudo it'll just do it for you?

it's actually faster if you run sudo as you don't have to do sudo pince.

Using sudo for operations like this actually not very safe as polkit escalation is the newer and better way to do things as it runs it as you, not root.
