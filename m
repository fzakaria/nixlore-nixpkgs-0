From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-vpn-client: init at version 3.0.0 & NixOS module
Date: Sat, 30 May 2026 18:03:47 +0000
Message-ID: <511518.rc3329105823@nixpkgs.nixlore.dev>
In-Reply-To: <511518.rc3326140859@nixpkgs.nixlore.dev>
References: <511518@nixpkgs.nixlore.dev> <511518.rc3326140859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511518#discussion_r3329105823
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix b/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +  pkg-config,
> +  runCommand,
> +  stdenv,
> +  stdenvNoCC,
> +  systemdLibs,
> +  xdg-utils,
> +  zenity,
> +  # keep-sorted end

Hello :)!

I'm assuming you tried to do something like this: `import <path-to-azure-vpn-client> pkgs`. If you want to use this right now, I recommend you vendor it like this:
```nix
modules = [
  <..>/modules/programs/azure-vpn-client.nix
  (
    { ... }:
    {
      nixpkgs.overlays = [
        (final: prev: {
          azure-vpn-client-unwrapped =
            prev.callPackage <...>/azure-vpn-client-unwrapped/package.nix
              { };
        })
      ];

      programs.azure-vpn-client.enable = true;
    }
  )
]
```
This should pull in everything required through the proper channels. In addition, `...` is not allowed in package declarations: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax.

 **_Please Note: I have just published a fix for the file picker when importing the profile, so be sure the use the latest source!_**

Feel free to get in touch with me if you're having trouble.
