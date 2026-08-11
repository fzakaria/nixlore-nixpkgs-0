From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64baserom: fix meta.position
Date: Tue, 11 Aug 2026 15:27:01 +0000
Message-ID: <551387.rc3759314850@nixpkgs.nixlore.dev>
In-Reply-To: <551387.patch.1e1f79a177c6@nixpkgs.nixlore.dev>
References: <551387@nixpkgs.nixlore.dev> <551387.patch.1e1f79a177c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551387#discussion_r3759314850
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64baserom/package.nix b/pkgs/by-name/sm/sm64baserom/package.nix
> @@ -28,12 +28,14 @@ let
> [...]
> -  result = runCommand "baserom-${region}-safety-dir" { } ''
> -    mkdir $out
> -    ln -s ${file} $out/${file.name}
> -  '';
> +  result =
> +    runCommand "baserom-${region}-safety-dir"
> +      {
> +        passthru.romPath = "${result.outPath}/${file.name}";

Now overriding silently makes a broken attribute available.
This would need `finalAttrs` pattern support in `runCommand` as a fix.
