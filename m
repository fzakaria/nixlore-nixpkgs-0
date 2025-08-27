From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lxde: various updates / cleanup
Date: Wed, 27 Aug 2025 14:59:03 +0000
Message-ID: <436105.rc2304238090@nixpkgs.nixlore.dev>
In-Reply-To: <436105.rc2302164675@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev> <436105.rc2302164675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105#discussion_r2304238090
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
> @@ -35,6 +45,8 @@ stdenv.mkDerivation rec {
>      ./lxappearance-0.6.3-xdg.system.data.dirs.patch
>    ];
>  
> +  env.XSLTPROC = lib.getExe' (lib.getBin libxslt) "xsltproc";

```nix
  getExe' =
    x: y:
    assert assertMsg (isDerivation x)
      "lib.meta.getExe': The first argument is of type ${typeOf x}, but it should be a derivation instead.";
    assert assertMsg (isString y)
      "lib.meta.getExe': The second argument is of type ${typeOf y}, but it should be a string instead.";
    assert assertMsg (match ".*/.*" y == null)
      "lib.meta.getExe': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
    "${getBin x}/bin/${y}";
```
You are absolutely right!
