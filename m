From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Mon, 10 Aug 2026 08:07:39 +0000
Message-ID: <549889.rc3747699277@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3747699277
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -49,15 +49,17 @@ rustPlatform.buildRustPackage {
>      makeWrapper $out/share/hayabusa-sec/hayabusa $out/bin/hayabusa
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = nix-update-script { rev-prefix = "v"; };

This broke the `maintainer` arg of `maintainers/scripts/update.nix`.

```suggestion
  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
```
