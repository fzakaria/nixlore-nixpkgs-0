From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: fix METADATA version
Date: Mon, 27 Jul 2026 14:27:34 +0000
Message-ID: <546275.rc3658106184@nixpkgs.nixlore.dev>
In-Reply-To: <546275.patch.36bc4bd99036@nixpkgs.nixlore.dev>
References: <546275@nixpkgs.nixlore.dev> <546275.patch.36bc4bd99036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546275#discussion_r3658106184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
> @@ -17,20 +17,19 @@
> [...]
>    __structuredAttrs = true;
> -  # nixpkgs-update: no auto update
>  
>    src = fetchFromGitHub {
>      owner = "MyreMylar";
>      repo = "pygame_gui";
> -    tag = "v_${finalAttrs.version}";
> +    tag = "v_${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}";

```suggestion
    tag = "v_${lib.replaceString "." "" finalAttrs.version}";
```
nit
