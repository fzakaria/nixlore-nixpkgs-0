From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zen-notes: init at v2.3.0
Date: Tue, 16 Jun 2026 19:49:35 +0000
Message-ID: <531304.rc3423590217@nixpkgs.nixlore.dev>
In-Reply-To: <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev> <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304#discussion_r3423590217
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +let
> +  pname = "zennotes";
> +  version = "2.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ZenNotes/zennotes/releases/download/v${version}/ZenNotes-${version}-linux-x86_64.AppImage";
> +    hash = "sha256-IvFGK7n3KQVGETmt6hQUy+bZNTOCkfuwH8ifl4KTxxw=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "ZenNotes";
    repo = "zennotes";
    tag = "v${version}";
    hash = "sha256-+tLPVnnMbtMa5blSwHav9ZMlnkUsrdG62mMGxhbmy6g=";
  };
```
Is there a good reason to use the AppImage instead of building from source?  The [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/) says:
>pkgs.appimageTools is a set of functions for extracting and wrapping [AppImage](https://appimage.org/) files. They are meant to be used if traditional packaging from source is infeasible, or if it would take too long.

If building from source is infeasible, the AppImage is fine, but if we can, building from the Github release would be ideal.
