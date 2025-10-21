From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Tue, 21 Oct 2025 20:54:53 +0000
Message-ID: <454147.rc2449677099@nixpkgs.nixlore.dev>
In-Reply-To: <454147.patch.c6ac6df30f36@nixpkgs.nixlore.dev>
References: <454147@nixpkgs.nixlore.dev> <454147.patch.c6ac6df30f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454147#discussion_r2449677099
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -186,7 +186,11 @@ let
>            overlays
>            ;
>        } res self super;
> +
> +      conflictingAttrs = lib.intersectAttrs res super;
>      in
> +    assert lib.assertMsg (conflictingAttrs == { })
> +      "The following attributes were defined in `all-packages.nix` and elsewhere, most likely in `by-name/`: ${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}";

Perhaps
```suggestion
      "The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}";
```
?
