From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 14:40:35 +0000
Message-ID: <501635.rc3036940364@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036893829@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036893829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036940364
X-GitHub-Login: yuannan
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

I move the diffs into just strings, the patches a very hard to update upon every version. you can see what changes i made to the patch. it should be able to resist updates to the files better than patches.

I don't feel like generating a new patch every time sometimes updates, it also makes it impossible for the automatic update script to work properly.

This is a bit less safe I will admit, but it can work automatically with a good margin of safety.
