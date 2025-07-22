From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Tue, 22 Jul 2025 07:01:25 +0000
Message-ID: <427071.rc2221429955@nixpkgs.nixlore.dev>
In-Reply-To: <427071.rc2221243297@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.rc2221243297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2221429955
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,214 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pike";
> +  version = "v8.0.2020";
> +
> +  src = fetchFromGitHub {
> +    owner = "pikelang";
> +    repo = "Pike";
> +    rev = finalAttrs.version;

its about version comparing. We have library functions like `versionAtLeast`/`versionOlder` that can get iffy with prefixes (though they deal with a `v` prefix on modern nix versions), those defer to `builtins.compareVersions`. Some more complex prefixes can get weird, *especially* if the git tag prefix changes across versions (not super uncommon). Further, it is unnecessary information (the tag is just relevant for fetching source, it shouldn't be user-facing). Add to that repology: they want stable uniform data from us. Not having version prefixes makes transferring that info to repology easier.

For the future: I see you have `nix-update-script`. You should set a fictitious older version in the package and run the update script. The update script should converge (as in, have stable output if run multiple time in sequence), and the result should be what you wrote. This verifies a couple things:
- update script working
- hash correct
- version format correct

Of course this won't find the `tag` vs `rev`/`hash` vs `sha256` issues,  but it is still a minimum of validation that i always do whenever someone adds an update script somewhere, and this would have caught the prefix.
