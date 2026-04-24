From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gonest: init at 0-unstable-2025-12-17
Date: Fri, 24 Apr 2026 14:34:45 +0000
Message-ID: <505796.rc3138389946@nixpkgs.nixlore.dev>
In-Reply-To: <505796.patch.eeea15fbf324@nixpkgs.nixlore.dev>
References: <505796@nixpkgs.nixlore.dev> <505796.patch.eeea15fbf324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505796#discussion_r3138389946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # picked up first.
> +  postFixup = ''
> +    wrapProgram "$out"/bin/gh-gonest \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
> +  '';
> +
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;

Using this pattern makes it hard for reviewers to visit the homepage to research things. Please just write the URL out.
