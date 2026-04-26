From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 07:51:38 +0000
Message-ID: <491081.rc3143172332@nixpkgs.nixlore.dev>
In-Reply-To: <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143172332
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    description = "Command line tools for Jaspr";
> +    longDescription = ''
> +      Command line tools for the Jaspr, a modern web framework for building websites in Dart. Supports SPAs, SSR and SSG.
> +    '';
> +    changelog = "https://pub.dev/packages/jaspr_cli/changelog#${
> +      lib.replaceString "." "" finalAttrs.version
> +    }";
> +    license = lib.licenses.mit;

IMO and following the general preferrance across nixpkgs is to use changelogs from github instead, as we are building from source. This allows the ability for the person to check what files have been changed in a release if they need to diagnose any breakages that they want to fix with upstream.

```suggestion
    changelog = "https://github.com/schultek/jaspr/releases/tag/jaspr-v${finalAttrs.version}";
    license = lib.licenses.mit;
```
