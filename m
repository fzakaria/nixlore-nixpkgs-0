From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] username-anarchy: 0.5 -> 0.6 and additional fixes and refactoring
Date: Sat, 08 Nov 2025 22:48:11 +0000
Message-ID: <459153.rc2507338879@nixpkgs.nixlore.dev>
In-Reply-To: <459153.patch.d1b09d862ba3@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev> <459153.patch.d1b09d862ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153#discussion_r2507338879
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
> @@ -24,12 +25,22 @@ stdenv.mkDerivation {
> [...]
> -    maintainers = [ maintainers.akechishiro ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      akechishiro
> +      letgamer
> +    ];
> +    platforms = lib.platforms.unix;

Did you try on MacOS (Darwin) devices, because I have no idea if the current package definition will work fine on MacOS, but platforms.unix means Darwin along Linux as far as I know.
Running ruby script works on Darwin but I don't know if the current derivation code would work out of the box on all UNIX considered platforms (I believe they are listed here : 

https://github.com/NixOS/nixpkgs/blob/0025296a0c2cb08990301e46bad270f933cfe4f7/lib/systems/inspect.nix#L304-L311

If we have any doubt, we should just use replace `unix` by `linux` as that's what has been tested on my end.

EDIT : Actually CI/CD could show us if it **builds** all fine or not on multiples platforms, but building successfully does not mean that the binary does work on these platforms as we have no tests in this derivation.
