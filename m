From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: configure updateScript for stable releases
Date: Mon, 12 Oct 2026 22:27:56 +0000
Message-ID: <573386.rc4252880103@nixpkgs.nixlore.dev>
In-Reply-To: <573386.patch.75ed36f236ba@nixpkgs.nixlore.dev>
References: <573386@nixpkgs.nixlore.dev> <573386.patch.75ed36f236ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573386#discussion_r4252880103
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
> @@ -84,6 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
>    # needed for fakegv tests
>    __darwinAllowLocalNetworking = true;
>  
> +  # TODO remove when 0.9.x becomes the stable release

instead of this, you better teach the script to not pick up pre-releases. Then whenever they publish a real 0.9 release, it will not need an update to the script.

```nix
passthru.updateScript = nix-update-script {
  extraArgs = [ "--use-github-releases" ];
};
```
