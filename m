From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunk: move skills to `$out/share/skills/hunk`
Date: Tue, 11 Aug 2026 08:14:54 +0000
Message-ID: <551371.rc3756285805@nixpkgs.nixlore.dev>
In-Reply-To: <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev> <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371#discussion_r3756285805
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -121,6 +130,7 @@ stdenv.mkDerivation {
>      runHook preInstallCheck
>  
>      $out/bin/hunk --version | grep -F ${version}
> +    test -f $out/share/skills/$pname/hunk-review/SKILL.md

nit: this test feels superfluous. We could simply `mkdir -p $out/share/skills/$pname/hunk-review` and copy the file there in the install phase. If a future revision moves or removes the file, the nix build will fail. Same result, but now everything stays in one place.
