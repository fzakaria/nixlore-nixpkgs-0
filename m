From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Sun, 03 May 2026 18:29:50 +0000
Message-ID: <515498.rc3178568220@nixpkgs.nixlore.dev>
In-Reply-To: <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev> <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#discussion_r3178568220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
> @@ -115,6 +115,24 @@ py.pkgs.buildPythonApplication rec {
>        inherit (nixosTests) netbox-upgrade;
>      };
>      updateScript = nix-update-script { };
> +    plugins = {
> +      netbox-attachments = py.pkgs.callPackage ./plugins/netbox-attachments.nix { };

I think
```suggestion
    plugins = let
      inherit (py.pkgs) callPackage;
    in
    {
      netbox-attachments = callPackage ./plugins/netbox-attachments.nix { };
```
would be a little nicer.
