From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20250703 -> 2025.20260202
Date: Mon, 02 Feb 2026 17:36:46 +0000
Message-ID: <479358.rc2755501535@nixpkgs.nixlore.dev>
In-Reply-To: <479358.patch.5851fddc7f0b@nixpkgs.nixlore.dev>
References: <479358@nixpkgs.nixlore.dev> <479358.patch.5851fddc7f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479358#discussion_r2755501535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
> @@ -63,8 +63,13 @@ in
> [...]
> +  fixedHashesNix =
> +    runCommand "fixed-hashes.nix"
> +      {
> +        unformatted = writeText "fixed-hashes.nix" "{${concatMapStrings hashLine sorted}}";
> +        nixfmt = pkgs.lib.getExe pkgs.nixfmt;
> +      }
> +      ''
> +        cat "$unformatted" | "$nixfmt" > "$out"

```suggestion
        nativeBuildInputs = [ pkgs.nixfmt ];
      }
      ''
        cat "$unformatted" | nixfmt > "$out"
```
