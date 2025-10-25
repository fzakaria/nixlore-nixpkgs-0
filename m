From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Sat, 25 Oct 2025 11:25:40 +0000
Message-ID: <453147.rc2462726646@nixpkgs.nixlore.dev>
In-Reply-To: <453147.patch.d2c39d0a24fe@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev> <453147.patch.d2c39d0a24fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#discussion_r2462726646
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
> @@ -37,6 +39,10 @@ rustPlatform.buildRustPackage {
>        --replace-fail '/usr/bin' "$out/bin"
>    '';
>  
> +  postFixup = ''
> +    addDriverRunpath "$out/bin/$pname"

I know this was already like that in the other PR, but JYSK: Please don't rely on `pname` matching the final executable's name. Just hardcode the expected name for now.

```suggestion
    addDriverRunpath "$out/bin/coolercontrold"
```

(Eventually this should prolly use the `mainProgram` attribute from `meta`, but implementing that in an override-compatible manner needs further changes. Adding a note to my todo list, will see when I have the spoons for that…)
