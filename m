From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:15:49 +0000
Message-ID: <501635.rc3036978510@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036890015@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036890015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036978510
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

I don't actually want to have sudo installed and I instead use doas so this is actually a feature for me.

I might have misunderstood how this particular implementation of pkexec works for pince then. From what I understand polkit is more dynamic and should only give access to the particular permissions as required, but if I'm understanding you correctly in this instance it just executes it as root anyway without more granularity?
