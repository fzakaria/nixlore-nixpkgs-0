From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:24:36 +0000
Message-ID: <501635.rc3036988304@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036893829@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036893829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036988304
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -158,13 +158,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      runHook postInstall
>    '';
> 
>    postFixup = ''
> +    makeWrapperArgs="$makeWrapperArgs ''${qtWrapperArgs[*]}"
>      wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
> +
> +    cat > $out/bin/pince << 'EOF'

I re-checked the replacement you have, and for the APPDIR replacement it does look like just replacing all occurrence is a better approach (as we're basically doing a semantics replacement, not some logic change).

Perhaps just remove the guards and just replace all occurrence instead?
