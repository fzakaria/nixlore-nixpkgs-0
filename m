From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 15:09:56 +0000
Message-ID: <508532.rc3065115868@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064895410@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064895410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3065115868
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -159,6 +166,14 @@ stdenv.mkDerivation (finalAttrs: {
>        genericName = "Desktop client for podman";
>        comment = finalAttrs.meta.description;
>        categories = [ "Utility" ];
> +      keywords = [

[upstream `.flatpak.desktop](https://github.com/podman-desktop/podman-desktop/blob/main/.flatpak.desktop)
```
Categories=Development;
Keywords=container;pod;image;volume;kubernetes;docker;kind;kubectl;
```

---

I didn't change the actual `category` as I do not have the insight into why the original maintainer placed `Utility` instead of `Desktop`, and I didn't want to overwrite that due to potential unforeseen dependency breakages. Is it okay to address? Also, was not 100% certain about `kind` and `kubectl` kws either.

FMPOV the final state of this segment should be

```
categories = [ "Development" ];
keywords = [
  "container"
  "pod"
  "image"
  "volume"
  "kubernetes"
  "docker"
  "kind"
  "kubectl"
];
```

Does that align with your expectations as well? @booxter ?

---

> I wonder if you can come up with a way to sync the .desktop attributes programmatically so that we are aligned with upstream going forward and don't regress.

If we were to pass the `.desktop` to the `makeDesktopItem`, how would that have been built? 
Could play with it and see where it lands me. Or do you have some specific hints for me? 🤔
