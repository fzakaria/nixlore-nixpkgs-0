From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: Patch to ensure compatibility with pandoc <3.8
Date: Sun, 30 Aug 2026 16:20:24 +0000
Message-ID: <557907.rc3889883800@nixpkgs.nixlore.dev>
In-Reply-To: <557907.rc3888935435@nixpkgs.nixlore.dev>
References: <557907@nixpkgs.nixlore.dev> <557907.rc3888935435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557907#discussion_r3889883800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -103,6 +103,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail '"--syntax-highlighting"' '"--highlight-style"'
> +    substituteInPlace $out/share/filters/modules/jog.lua \
> +      --replace-fail "elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or" "elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
> +          element.head = jogger(element.head)
> +          element.body = jogger(element.body)
> +        elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or"
> +  '';
> +

We usually do not want to do conditional patches as they are easily forgotten, but yeah, a patch is probably better here.
