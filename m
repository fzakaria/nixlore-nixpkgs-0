From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:28:12 +0000
Message-ID: <501635.rc3036992352@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036893829@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036893829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036992352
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

replace all could be a problem if they add more of that string into the files, this checks the counts and just replaces them after it's validated the counts.

this lets lines move up and down more freely then in a patch as long as the count stays the same.

I will admit, this is less safe than a patch, but the chances of a change that changes the core functions WRT to GDB maintaining the count and then also passing a manual test by me is very slim. I would say it's pretty much the perfect storm if that gets past me and into the main repo.

I think keeping the guard is safer without any major overhead. If I do need to fix the patch I can do so much faster as it's just a simple recount, not a new patch diff.
