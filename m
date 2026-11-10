From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:57:52 +0000
Message-ID: <581925.rc4531047187@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528143784@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528143784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531047187
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +        ''
> +          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
> +        '';
> +
> +    updateScript = _experimental-update-script-combinators.sequence [
> +
> +      (nix-update-script {
> +        # Tags carry no `v` prefix. Upstream marks every `-previewN` release as a

Fair. The version notes are consolidated in one place now and the duplicated one is gone, and I trimmed the prose elsewhere too: 51 comment lines down to 39. Two warnings stayed because they are traps I actually hit. `extraWrapProgramArgs` has to remain on one line. The dart fixup hook `eval`s it, so a newline becomes a second shell command. And the override argument must not be named `starsector`: `callPackage` fills any argument it can resolve from the package set, so a nullable `starsector` would pull the game into every closure.
