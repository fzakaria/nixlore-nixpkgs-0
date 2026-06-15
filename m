From: "rattboi" <rattboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Mon, 15 Jun 2026 23:15:23 +0000
Message-ID: <526632.rc3417117620@nixpkgs.nixlore.dev>
In-Reply-To: <526632.rc3401667450@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.rc3401667450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r3417117620
X-GitHub-Login: rattboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  debianPatch =
> +    patchname: sha256:
> +    fetchpatch {
> +      name = "${patchname}.patch";
> +      url = "https://sources.debian.org/data/main/n/noiz2sa/${debianVersion}/debian/patches/${patchname}.patch";
> +      inherit sha256;
> +    };
> +in

How's this instead? I could also move the `let` to just apply to the patches array. I like the `debianPatch` helper, but maybe its better not to? This is an augmentation of what `torus-fighters` build is doing, and I like the DRY approach.
