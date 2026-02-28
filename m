From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Sat, 28 Feb 2026 21:23:34 +0000
Message-ID: <464976.rc2867914542@nixpkgs.nixlore.dev>
In-Reply-To: <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r2867914542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +      mkdir -p $out/bin
> +
> +      cp -Lr Release/* $out/Samples
> +      rm -r $out/Samples/UnitTests
> +
> +      for dir in $out/Samples/*/; do
> +        for file in "$dir"/*; do
> +            [[ -x "$file" ]] && [[ -f "$file" ]] \

I found recommend to use find with a filter instead
