From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Sun, 28 Jun 2026 16:17:31 +0000
Message-ID: <520557.rc3488169252@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3488169252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  runtimeDeps = [
> +    hwdata
> +  ];
> +
> +  postPatch = ''
> +      substituteInPlace crates/cardwire-daemon/src/core/pci/pci_device.rs \
> +    --replace-fail "/usr/share/hwdata/pci.ids" "${hwdata}/share/hwdata/pci.ids"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace crates/cardwire-daemon/src/core/pci/pci_device.rs \
      --replace-fail "/usr/share/hwdata/pci.ids" "${hwdata}/share/hwdata/pci.ids"
  '';
```
postPatch is usually placed after src
